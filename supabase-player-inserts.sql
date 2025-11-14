-- Insert clubs first (with ON CONFLICT to avoid duplicates if already exists)
INSERT INTO club (name) VALUES 
    ('FC 안재윤'),
    ('FC 조슈아'),
    ('FC 김산')
ON CONFLICT DO NOTHING;

-- Insert all players with their attributes (IDs will be auto-generated)
INSERT INTO player (name, nickname, image_url, position, best_foot, height, weight, club_id, attributes, created_at, updated_at) VALUES
-- Rank 1
('보첼로조슈아', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 80, "shooting": 100, "passing": 100, "dribbling": 100, "defending": 100, "physical": 90, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 2
('이현구(수사단)', '', '', 'LW', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 100, "shooting": 100, "passing": 90, "dribbling": 100, "defending": 90, "physical": 90, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 3
('최태성', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 70, "shooting": 100, "passing": 100, "dribbling": 90, "defending": 100, "physical": 90, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 4
('강예준', '', '', 'LW', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 80, "shooting": 90, "passing": 70, "dribbling": 90, "defending": 90, "physical": 80, "stamina": 100}'::jsonb, NOW(), NOW()),
-- Rank 5
('김영섭', '', '', 'LW', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 100, "shooting": 90, "passing": 80, "dribbling": 90, "defending": 70, "physical": 70, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 6
('김산', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 80, "passing": 80, "dribbling": 90, "defending": 100, "physical": 80, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 7
('안홍민', '', '', 'LW', 'left', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 80, "shooting": 80, "passing": 80, "dribbling": 90, "defending": 80, "physical": 80, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 8
('함주현', '', '', 'RW', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 90, "shooting": 90, "passing": 70, "dribbling": 70, "defending": 70, "physical": 90, "stamina": 90}'::jsonb, NOW(), NOW()),
-- Rank 9
('김범준(군경단)', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 90, "passing": 70, "dribbling": 70, "defending": 90, "physical": 100, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 10
('김지민', '(부상)', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 80, "shooting": 60, "passing": 70, "dribbling": 70, "defending": 100, "physical": 90, "stamina": 90}'::jsonb, NOW(), NOW()),
-- Rank 11
('진준민', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 90, "passing": 80, "dribbling": 90, "defending": 80, "physical": 80, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 12
('남승민', '', '', 'ST', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 90, "passing": 70, "dribbling": 70, "defending": 80, "physical": 90, "stamina": 90}'::jsonb, NOW(), NOW()),
-- Rank 13
('이승섭', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 80, "shooting": 80, "passing": 80, "dribbling": 90, "defending": 70, "physical": 70, "stamina": 90}'::jsonb, NOW(), NOW()),
-- Rank 14
('최인우', '', 'https://www.fifaratings.com/wp-content/uploads/mohamed-salah-fc-rating-300x300.png', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 80, "shooting": 80, "passing": 80, "dribbling": 90, "defending": 70, "physical": 70, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 15
('정철원', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 80, "passing": 90, "dribbling": 80, "defending": 80, "physical": 70, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 16
('최세인', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 70, "shooting": 80, "passing": 70, "dribbling": 90, "defending": 80, "physical": 70, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 17
('박현영', '', '', 'CM', 'right', 180, 75, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 70, "shooting": 80, "passing": 70, "dribbling": 90, "defending": 70, "physical": 70, "stamina": 90}'::jsonb, NOW(), NOW()),
-- Rank 18
('배준형', '', '', 'LW', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 90, "shooting": 80, "passing": 70, "dribbling": 90, "defending": 70, "physical": 70, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 19
('김용현(데관팀)', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 70, "shooting": 70, "passing": 80, "dribbling": 80, "defending": 70, "physical": 90, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 20
('이형일', '', '', 'ST', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 70, "shooting": 100, "passing": 60, "dribbling": 70, "defending": 70, "physical": 80, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 21
('안재윤', '', '', 'CM', 'right', 175, 70, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 70, "shooting": 90, "passing": 70, "dribbling": 70, "defending": 70, "physical": 80, "stamina": 60}'::jsonb, NOW(), NOW()),
-- Rank 22
('이기정', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 60, "shooting": 70, "passing": 70, "dribbling": 80, "defending": 80, "physical": 70, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 23
('이온조', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 70, "shooting": 80, "passing": 70, "dribbling": 80, "defending": 70, "physical": 60, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 24
('박상우', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 70, "passing": 70, "dribbling": 70, "defending": 70, "physical": 60, "stamina": 90}'::jsonb, NOW(), NOW()),
-- Rank 25
('김용현(정비팀)', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 70, "shooting": 70, "passing": 70, "dribbling": 90, "defending": 70, "physical": 60, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 26
('성종원', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 60, "shooting": 70, "passing": 70, "dribbling": 80, "defending": 70, "physical": 80, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 27
('유주형', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 70, "passing": 70, "dribbling": 70, "defending": 70, "physical": 80, "stamina": 60}'::jsonb, NOW(), NOW()),
-- Rank 28
('엄호용', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 70, "shooting": 60, "passing": 70, "dribbling": 60, "defending": 80, "physical": 70, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 29
('방하민', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 70, "shooting": 70, "passing": 70, "dribbling": 70, "defending": 70, "physical": 70, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 30
('강우석', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 70, "shooting": 60, "passing": 70, "dribbling": 60, "defending": 70, "physical": 80, "stamina": 70}'::jsonb, NOW(), NOW()),
-- Rank 31
('문성윤', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 60, "shooting": 60, "passing": 60, "dribbling": 60, "defending": 70, "physical": 70, "stamina": 80}'::jsonb, NOW(), NOW()),
-- Rank 32
('조영재', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 70, "shooting": 60, "passing": 80, "dribbling": 70, "defending": 70, "physical": 50, "stamina": 60}'::jsonb, NOW(), NOW()),
-- Rank 33
('최성민', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), '{"pace": 70, "shooting": 60, "passing": 70, "dribbling": 60, "defending": 60, "physical": 70, "stamina": 60}'::jsonb, NOW(), NOW()),
-- Rank 34
('김동휘', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 김산'), '{"pace": 60, "shooting": 60, "passing": 60, "dribbling": 70, "defending": 50, "physical": 60, "stamina": 60}'::jsonb, NOW(), NOW()),
-- Rank 35
('박동윤', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), '{"pace": 60, "shooting": 60, "passing": 60, "dribbling": 50, "defending": 60, "physical": 60, "stamina": 60}'::jsonb, NOW(), NOW()),
-- Rank 36 (no attributes)
('김태인', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), NULL, NOW(), NOW()),
-- Rank 37 (no attributes)
('유재훈', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 안재윤'), NULL, NOW(), NOW()),
-- Rank 38 (no attributes)
('박규태', '', '', 'CM', 'right', 0, 0, (SELECT id FROM club WHERE name = 'FC 조슈아'), NULL, NOW(), NOW());
