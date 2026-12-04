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

@app.route("/schedule")
def get_schedule():   
    schedule = data_module.get_weekly_schedule( get_db() )

    if not schedule:
        return jsonify( {"error": "No schedule found"} ), 404

    return jsonify(schedule)






# --- Example API Routes ---

# @app.get("/users/<int:user_id>")
# def get_user(user_id):
#     conn = get_db()
#     with conn.cursor(dictionary=True) as cursor:
#         cursor.execute("SELECT id, name, email FROM users WHERE id = %s", (user_id,))
#         user = cursor.fetchone()
    
#     if not user:
#         return jsonify({"error": "User not found"}), 404
#     return jsonify(user)

# @app.post("/users")
# def create_user():
#     data = request.get_json()
#     conn = get_db()
#     try:
#         with conn.cursor() as cursor:
#             cursor.execute(
#                 "INSERT INTO users (name, email) VALUES (%s, %s)",
#                 (data["name"], data["email"])
#             )
#             conn.commit()
#             new_id = cursor.lastrowid
#         return jsonify({"id": new_id, "name": data["name"]}), 201
#     except Error as e:
#         conn.rollback()
#         return jsonify({"error": str(e)}), 400

# if __name__ == "__main__":
#     app.run(debug=True)