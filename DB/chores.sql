INSERT INTO chores (chore_name)
VALUES
    ('Entrances'),
    ('Common room'),
    ('Lobby'),
    ('Laundry room');

INSERT INTO chore_tasks (chore_id, description)
VALUES
    ((SELECT id FROM chores WHERE chore_name = 'Lobby'), 'Vacuum mat & wipe marks off walls.'),
    ((SELECT id FROM chores WHERE chore_name = 'Lobby'), 'Vacuum carpets.'),
    ((SELECT id FROM chores WHERE chore_name = 'Lobby'), 'Wash front door, handles, windows, and sills.'),
    ((SELECT id FROM chores WHERE chore_name = 'Lobby'), 'Keep mailbox tidy and dispose of old flyers/papers.');

INSERT INTO chore_tasks (chore_id, description)
VALUES
    ((SELECT id FROM chores WHERE chore_name = 'Common room'), 'Clean windows and sills. Wipe marks off walls.'),
    ((SELECT id FROM chores WHERE chore_name = 'Common room'), 'Wash bathroom floor. Empty garbage if applicable.'),
    ((SELECT id FROM chores WHERE chore_name = 'Common room'), 'Vacuum carpet including the hallway (west-side only).'),
    ((SELECT id FROM chores WHERE chore_name = 'Common room'), 'Dust & wipe counters.'),
    ((SELECT id FROM chores WHERE chore_name = 'Common room'), 'Empty and clean the vacuum cleaner.');

INSERT INTO chore_tasks (chore_id, description)
VALUES
    ((SELECT id FROM chores WHERE chore_name = 'Laundry room'), 'Clean inside & outside of washers and dryers.'),
    ((SELECT id FROM chores WHERE chore_name = 'Laundry room'), 'Clean sink and table. Empty garbage.'),
    ((SELECT id FROM chores WHERE chore_name = 'Laundry room'), 'Vacuum or wipe floor and wash the window.'),
    ((SELECT id FROM chores WHERE chore_name = 'Laundry room'), 'Wipe marks off walls and door.'),
    ((SELECT id FROM chores WHERE chore_name = 'Laundry room'), 'Tidy area around garbage bin.');

INSERT INTO chore_tasks (chore_id, description)
VALUES
    ((SELECT id FROM chores WHERE chore_name = 'Entrances'), 'Vacuum elevator mat, wipe walls, and clean door track on each door.'),
    ((SELECT id FROM chores WHERE chore_name = 'Entrances'), 'Wash floor in parking lot lobby.'),
    ((SELECT id FROM chores WHERE chore_name = 'Entrances'), 'Clean west and east entrances.'),
    ((SELECT id FROM chores WHERE chore_name = 'Entrances'), 'Tidy west-side storage room on main floor.'),
    ((SELECT id FROM chores WHERE chore_name = 'Entrances'), 'Wash doors and door handles on main floor stairwells.');