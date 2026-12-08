import os
from flask import Flask, g, jsonify, request
from mysql.connector import pooling, Error
from dotenv import load_dotenv
from data_module import DataModule

app = Flask(__name__)

def require_env(name):
    value = os.environ.get(name)
    if not value:
        raise RuntimeError(f"Missing required environment variable: {name}")
    return value

#Load environment variables
load_dotenv()

#Initialize connection pool
db_pool = pooling.MySQLConnectionPool (
    pool_name = "flask_api_pool",
    pool_size = 10,
    pool_reset_session = True,
    host = require_env("DB_HOST"),
    user = require_env("DB_USER"),
    password =  require_env("DB_PASSWORD"),
    database = require_env("DB_NAME")
)

#Helper to get a connection for the current request
def get_db():
    if "db" not in g:
        g.db = db_pool.get_connection()
    return g.db

#Automatically return the connection to the pool after every request
@app.teardown_appcontext
def close_db(exception=None):
    db = g.pop("db", None)
    if db is not None:
        # With a pooled connection, .close() returns it to the pool
        db.close()

data_module = DataModule()

@app.route("/")
def hello_world():
    return "<p>Hello world<p>"

@app.get("/weekly_schedule")
def get_schedule():   
    schedule = data_module.get_weekly_schedule( get_db() )

    if not schedule:
        return jsonify( {"error": "No schedule found"} ), 404

    return jsonify(schedule)

#Get tasks for a specific chore, including the person who's assigned to it
@app.get("/chore_tasks/<string:chore_name")
def get_chore_tasks(chore_name):
    tasks = data_module.get_chore_tasks( get_db(), chore_name )

    return jsonify(tasks)

@app.get("/this_week")
def get_this_week():
    this_week = data_module.get_weekly_schedule_with_tasks( get_db() )

    return jsonify(this_week)

#Check off that an entire chore is done

#Check off that a chore task is done
