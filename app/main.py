from fastapi import FastAPI
from psycopg.rows import dict_row
from fastapi import HTTPException
from app.db import get_connection
from fastapi import Request
from fastapi.templating import Jinja2Templates

app = FastAPI()
templates = Jinja2Templates(directory="app/templates")

@app.get("/")
def home(request: Request):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            # LEFT JOIN keeps shows with zero episodes; count(e.id) skips the NULLs
            # that produces, so those shows count 0 instead of 1.
            cur.execute(
                """
                SELECT d.show_name, d.show_slug, d.dj_name,
                       count(e.id)     AS episode_count,
                       max(e.air_date) AS latest_air_date
                FROM djs d
                LEFT JOIN episodes e ON e.dj_id = d.id
                GROUP BY d.id
                ORDER BY d.show_name
                """
            )
            shows = cur.fetchall()
    return templates.TemplateResponse(request, "index.html", {"shows": shows})


@app.get("/health/db")
def health_db():
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("SELECT count(*) FROM djs")
            (count,) = cur.fetchone()
    return {"database": "ok", "djs": count}


@app.get("/episodes/{episode_id}")
def episode(episode_id: int, request: Request):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            cur.execute(
                """
                SELECT e.id, e.title, e.air_date,
                       d.dj_name, d.show_name, d.show_slug
                FROM episodes e
                JOIN djs d ON d.id = e.dj_id
                WHERE e.id = %s
                """,
                (episode_id,),
            )
            episode = cur.fetchone()
            if episode is None:
                raise HTTPException(status_code=404, detail="Episode not found")
            cur.execute(
                """
                SELECT et.position, t.title, t.artist
                FROM episode_tracks et
                JOIN tracks t ON t.id = et.track_id
                WHERE et.episode_id = %s
                ORDER BY et.position
                """,
                (episode_id,),
            )
            tracks = cur.fetchall()
            
            
    return templates.TemplateResponse(request, "episode.html", 
        {"episode": episode, "tracks": tracks})

@app.get("/shows/{slug}")
def get_show(request: Request, slug: str):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            cur.execute(
                """
                SELECT d.id, d.show_name, d.description, d.dj_name
                FROM djs d
                WHERE d.show_slug = %s
                """,
                (slug,),
            )
            show = cur.fetchone()
            if show is None:
                raise HTTPException(status_code=404, detail="show not found")
            cur.execute(
                """
                SELECT ep.id, ep.air_date, ep.title
                FROM episodes ep
                WHERE ep.dj_id = %s
                ORDER BY ep.air_date DESC
                """,
                (show["id"],),
            )
            episodes = cur.fetchall()
    return templates.TemplateResponse(request, "show.html", 
        {"show": show, "episodes": episodes})
