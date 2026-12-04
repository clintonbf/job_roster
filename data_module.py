#This module is for defining all of the queries needed for the project
from enum import Enum
from mysql.connector import Error
from flask import jsonify

class Queries(Enum):
    SCHEDULE = ""
    WEEK_SCHEDULE = "SELECT * FROM v_weekly_chore_schedule vwcs WHERE week_start = ( SELECT DATE_SUB(CURDATE(), INTERVAL WEEKDAY(CURDATE()) DAY) )"

class DataModule:
    def __init__(self):
        pass
  
    def get_weekly_schedule(self, connection):
        with connection.cursor(dictionary = True) as cursor:
            cursor.execute(Queries.WEEK_SCHEDULE.value)
            schedule = cursor.fetchone()
                        
            return schedule