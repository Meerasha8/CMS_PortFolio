from flask import Blueprint, render_template
from db import get_db

home_bp = Blueprint("home", __name__)

@home_bp.route("/")
def index():
    db = get_db()
    result = db.table("home").select("*").eq("id", 1).execute()
    data = result.data[0] if result.data else {}
    return render_template("home.html", home=data)
