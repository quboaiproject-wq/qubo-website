import os
from flask import Flask, render_template

app = Flask(__name__)

@app.route("/health")
def health():
    return {"status": "ok"}, 200

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/education")
def education():
    return render_template("education.html")

@app.route("/projects")
def projects():
    return render_template("projects.html")

@app.route("/services")
def services():
    return render_template("services.html")

@app.route("/community")
def community():
    return render_template("community.html")

@app.route("/events")
def events():
    return render_template("events.html")

@app.route("/about")
def about():
    return render_template("about.html")

if __name__ == "__main__":
    # Local development only. Production uses Gunicorn via Procfile / Render.
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 5001)), debug=False)
