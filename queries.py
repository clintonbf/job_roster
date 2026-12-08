from enum import Enum

class Queries(Enum):
    SCHEDULE = ""
    WEEK_SCHEDULE = "SELECT * FROM v_weekly_chore_schedule vwcs WHERE week_start = ( SELECT DATE_SUB(CURDATE(), INTERVAL WEEKDAY(CURDATE()) DAY) )"
    CHORE_TASKS = """SELECT ct.id, ct.description FROM chore_tasks ct JOIN chores c ON c.id = ct.chore_id WHERE c.chore_name = %s ORDER BY ct.id"""