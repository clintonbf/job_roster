#This module is for defining all of the queries needed for the project
from mysql.connector import Error
from flask import jsonify
from queries import Queries

class DataModule:
    def __init__(self):
        pass

    def get_weekly_schedule(self, connection):
        with connection.cursor(dictionary = True) as cursor:
            cursor.execute(Queries.WEEK_SCHEDULE.value)
            schedule = cursor.fetchone()

            return schedule

    def get_chore_tasks(self, connection, chore_name):
        with connection.cursor(dictionary = True) as cursor:
            cursor.execute(Queries.CHORE_TASKS.value, (chore_name,))
            chore_tasks = cursor.fetchall()

            return chore_tasks

    def _build_schedule(self, rows):
        chores = {}

        for row in rows:
            chore = chores.setdefault(row["chore_name"], {
                "chore": row["chore_name"],
                "member": f"{row['given_name']} {row['surname']}",
                "completed": bool(row["is_completed"]),
                "tasks": [],
            })

            if row["task_id"] is not None:  # LEFT JOIN gives NULLs for a chore with no tasks
                chore["tasks"].append(row["task_description"])
    
        return {
            "week_start": rows[0]["week_start"],
            "chores": list(chores.values()),
        }

    def get_weekly_schedule_with_tasks(self, connection):
        with connection.cursor(dictionary = True) as cursor:
            cursor.execute(Queries.WEEK_SCHEDULE_WITH_CHORES.value)
            week_with_tasks = cursor.fetchall()

            if not week_with_tasks:
                 return jsonify({"week_start": None, "week_end": None, "chores": []})

            return self._build_schedule(week_with_tasks)
