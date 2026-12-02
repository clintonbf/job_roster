CREATE TABLE IF NOT EXISTS members (
    id INT AUTO_INCREMENT,
    given_name VARCHAR(128) NOT NULL,
    surname VARCHAR(128) NOT NULL,
    email VARCHAR(255) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_member_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS chores (
    id INT AUTO_INCREMENT,
    chore_name VARCHAR(128) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_chore_name (chore_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS chore_tasks (
    id INT AUTO_INCREMENT,
    chore_id INT NOT NULL,
    description VARCHAR(255),
    PRIMARY KEY (id),
    CONSTRAINT fk_chore_task_chore
        FOREIGN KEY (chore_id) REFERENCES chores (id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS chore_schedule (
    id INT AUTO_INCREMENT,
    start_date DATETIME,
    member_id INT NOT NULL,
    chore_id INT NOT NULL,
    is_completed BOOLEAN NOT NULL default FALSE,
    PRIMARY KEY (id),
    CONSTRAINT fk_chore_schedule_chore
        FOREIGN KEY (chore_id) REFERENCES chores (id)
        ON DELETE CASCADE,
    CONSTRAINT fk_chore_schedule_member
        FOREIGN KEY (member_id) REFERENCES members (id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS chore_log (
    id INT AUTO_INCREMENT,
    chore_schedule_id INT NOT NULL,
    logged_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_chore_log_schedule
        FOREIGN KEY (chore_schedule_id) REFERENCES chore_schedule (id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS chore_task_schedule (
    id INT AUTO_INCREMENT,
    chore_schedule_id INT NOT NULL,
    chore_task_id INT NOT NULL,
    is_completed BOOLEAN NOT NULL default FALSE,
    PRIMARY KEY (id),
    CONSTRAINT fk_chore_task_schedule_schedule
        FOREIGN KEY (chore_schedule_id) REFERENCES chore_schedule (id)
        ON DELETE CASCADE,
    CONSTRAINT fk_chore_task_schedule_task
        FOREIGN KEY (chore_task_id) REFERENCES chore_tasks (id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;