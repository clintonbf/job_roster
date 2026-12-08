from enum import Enum

class Queries(Enum):
    SCHEDULE = ""
    WEEK_SCHEDULE = "SELECT * FROM v_weekly_chore_schedule vwcs WHERE week_start = ( SELECT DATE_SUB(CURDATE(), INTERVAL WEEKDAY(CURDATE()) DAY) )"

    CHORE_TASKS = "SELECT ct.id, ct.description FROM chore_tasks ct JOIN chores c ON c.id = ct.chore_id WHERE c.chore_name = %s ORDER BY ct.id"

    WEEK_SCHEDULE_WITH_CHORES = """
        SELECT
            wk.week_start,
            DATE_ADD(wk.week_start, INTERVAL 6 DAY) AS week_end,
            c.chore_name,
            m.id                                    AS member_id,
            m.given_name,
            m.surname,
            cs.is_completed,
            ct.id                                   AS task_id,
            ct.description                          AS task_description
        FROM (
            SELECT DATE_SUB(CURDATE(), INTERVAL WEEKDAY(CURDATE()) DAY) AS week_start
        ) AS wk
        JOIN chore_schedule cs
        ON  cs.start_date >= wk.week_start
        AND cs.start_date <  DATE_ADD(wk.week_start, INTERVAL 7 DAY)
        JOIN chores  c  ON c.id  = cs.chore_id
        JOIN members m  ON m.id  = cs.member_id
        LEFT JOIN chore_tasks ct ON ct.chore_id = c.id
        ORDER BY c.id, ct.id
    """
