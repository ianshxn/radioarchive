from fastapi import FastAPI
from psycopg.rows import dict_row
from fastapi import HTTPException
from app.db import get_connection
from fastapi import Request
from fastapi.templating import Jinja2Templates

app = FastAPI()
templates = Jinja2Templates(directory="app/templates")

@app.get("/")
def home():
    return {"hello": "world"}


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