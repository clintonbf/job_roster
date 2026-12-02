-- Chore schedule: 17 weeks, Mon 2026-11-30 through Sun 2027-03-28
-- Members are taken in table order, four per week, continuing round the list.
-- Each week's four chores are matched to those members so that nobody repeats
-- their previous chore and everyone gets a mix of all four chores.
-- Prerequisite: members and chores must already be loaded.

-- Member IDs are looked up by email
SET @m1  = (SELECT id FROM members WHERE email = 'clintonf+chore1@gmail.com');
SET @m2  = (SELECT id FROM members WHERE email = 'clintonf+chore2@gmail.com');
SET @m3  = (SELECT id FROM members WHERE email = 'clintonf+chore3@gmail.com');
SET @m4  = (SELECT id FROM members WHERE email = 'clintonf+chore4@gmail.com');
SET @m5  = (SELECT id FROM members WHERE email = 'clintonf+chore5@gmail.com');
SET @m6  = (SELECT id FROM members WHERE email = 'clintonf+chore6@gmail.com');
SET @m7  = (SELECT id FROM members WHERE email = 'clintonf+chore7@gmail.com');
SET @m8  = (SELECT id FROM members WHERE email = 'clintonf+chore8@gmail.com');
SET @m9  = (SELECT id FROM members WHERE email = 'clintonf+chore9@gmail.com');
SET @m10 = (SELECT id FROM members WHERE email = 'clintonf+chore10@gmail.com');

-- Chore IDs are looked up by name
SET @entrances    = (SELECT id FROM chores WHERE chore_name = 'Entrances');
SET @common_room  = (SELECT id FROM chores WHERE chore_name = 'Common room');
SET @lobby        = (SELECT id FROM chores WHERE chore_name = 'Lobby');
SET @laundry_room = (SELECT id FROM chores WHERE chore_name = 'Laundry room');

INSERT INTO chore_schedule (start_date, member_id, chore_id)
VALUES
    -- Week 1: Mon 2026-11-30
    ('2026-11-30', @m1, @entrances),  -- Clinton: Entrances
    ('2026-11-30', @m2, @common_room),  -- Bruce: Common room
    ('2026-11-30', @m3, @lobby),  -- Dick: Lobby
    ('2026-11-30', @m4, @laundry_room),  -- Barbara: Laundry room
    -- Week 2: Mon 2026-12-07
    ('2026-12-07', @m5, @entrances),  -- Alfred: Entrances
    ('2026-12-07', @m6, @common_room),  -- Jervis: Common room
    ('2026-12-07', @m7, @lobby),  -- Pam: Lobby
    ('2026-12-07', @m8, @laundry_room),  -- Jim: Laundry room
    -- Week 3: Mon 2026-12-14
    ('2026-12-14', @m9, @entrances),  -- Edward: Entrances
    ('2026-12-14', @m10, @common_room),  -- Oswald: Common room
    ('2026-12-14', @m1, @lobby),  -- Clinton: Lobby
    ('2026-12-14', @m2, @laundry_room),  -- Bruce: Laundry room
    -- Week 4: Mon 2026-12-21
    ('2026-12-21', @m3, @entrances),  -- Dick: Entrances
    ('2026-12-21', @m4, @common_room),  -- Barbara: Common room
    ('2026-12-21', @m5, @lobby),  -- Alfred: Lobby
    ('2026-12-21', @m6, @laundry_room),  -- Jervis: Laundry room
    -- Week 5: Mon 2026-12-28
    ('2026-12-28', @m7, @entrances),  -- Pam: Entrances
    ('2026-12-28', @m8, @common_room),  -- Jim: Common room
    ('2026-12-28', @m9, @lobby),  -- Edward: Lobby
    ('2026-12-28', @m10, @laundry_room),  -- Oswald: Laundry room
    -- Week 6: Mon 2027-01-04
    ('2027-01-04', @m2, @entrances),  -- Bruce: Entrances
    ('2027-01-04', @m1, @common_room),  -- Clinton: Common room
    ('2027-01-04', @m4, @lobby),  -- Barbara: Lobby
    ('2027-01-04', @m3, @laundry_room),  -- Dick: Laundry room
    -- Week 7: Mon 2027-01-11
    ('2027-01-11', @m6, @entrances),  -- Jervis: Entrances
    ('2027-01-11', @m5, @common_room),  -- Alfred: Common room
    ('2027-01-11', @m8, @lobby),  -- Jim: Lobby
    ('2027-01-11', @m7, @laundry_room),  -- Pam: Laundry room
    -- Week 8: Mon 2027-01-18
    ('2027-01-18', @m10, @entrances),  -- Oswald: Entrances
    ('2027-01-18', @m9, @common_room),  -- Edward: Common room
    ('2027-01-18', @m2, @lobby),  -- Bruce: Lobby
    ('2027-01-18', @m1, @laundry_room),  -- Clinton: Laundry room
    -- Week 9: Mon 2027-01-25
    ('2027-01-25', @m4, @entrances),  -- Barbara: Entrances
    ('2027-01-25', @m3, @common_room),  -- Dick: Common room
    ('2027-01-25', @m6, @lobby),  -- Jervis: Lobby
    ('2027-01-25', @m5, @laundry_room),  -- Alfred: Laundry room
    -- Week 10: Mon 2027-02-01
    ('2027-02-01', @m8, @entrances),  -- Jim: Entrances
    ('2027-02-01', @m7, @common_room),  -- Pam: Common room
    ('2027-02-01', @m10, @lobby),  -- Oswald: Lobby
    ('2027-02-01', @m9, @laundry_room),  -- Edward: Laundry room
    -- Week 11: Mon 2027-02-08
    ('2027-02-08', @m1, @entrances),  -- Clinton: Entrances
    ('2027-02-08', @m2, @common_room),  -- Bruce: Common room
    ('2027-02-08', @m3, @lobby),  -- Dick: Lobby
    ('2027-02-08', @m4, @laundry_room),  -- Barbara: Laundry room
    -- Week 12: Mon 2027-02-15
    ('2027-02-15', @m5, @entrances),  -- Alfred: Entrances
    ('2027-02-15', @m6, @common_room),  -- Jervis: Common room
    ('2027-02-15', @m7, @lobby),  -- Pam: Lobby
    ('2027-02-15', @m8, @laundry_room),  -- Jim: Laundry room
    -- Week 13: Mon 2027-02-22
    ('2027-02-22', @m9, @entrances),  -- Edward: Entrances
    ('2027-02-22', @m10, @common_room),  -- Oswald: Common room
    ('2027-02-22', @m1, @lobby),  -- Clinton: Lobby
    ('2027-02-22', @m2, @laundry_room),  -- Bruce: Laundry room
    -- Week 14: Mon 2027-03-01
    ('2027-03-01', @m3, @entrances),  -- Dick: Entrances
    ('2027-03-01', @m4, @common_room),  -- Barbara: Common room
    ('2027-03-01', @m5, @lobby),  -- Alfred: Lobby
    ('2027-03-01', @m6, @laundry_room),  -- Jervis: Laundry room
    -- Week 15: Mon 2027-03-08
    ('2027-03-08', @m7, @entrances),  -- Pam: Entrances
    ('2027-03-08', @m8, @common_room),  -- Jim: Common room
    ('2027-03-08', @m9, @lobby),  -- Edward: Lobby
    ('2027-03-08', @m10, @laundry_room),  -- Oswald: Laundry room
    -- Week 16: Mon 2027-03-15
    ('2027-03-15', @m2, @entrances),  -- Bruce: Entrances
    ('2027-03-15', @m1, @common_room),  -- Clinton: Common room
    ('2027-03-15', @m4, @lobby),  -- Barbara: Lobby
    ('2027-03-15', @m3, @laundry_room),  -- Dick: Laundry room
    -- Week 17: Mon 2027-03-22
    ('2027-03-22', @m6, @entrances),  -- Jervis: Entrances
    ('2027-03-22', @m5, @common_room),  -- Alfred: Common room
    ('2027-03-22', @m8, @lobby),  -- Jim: Lobby
    ('2027-03-22', @m7, @laundry_room);  -- Pam: Laundry room
