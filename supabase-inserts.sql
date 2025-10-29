-- SQL INSERT statements for Supabase Players table
-- Run these in your Supabase SQL editor

-- First, create the table if it doesn't exist
CREATE TABLE IF NOT EXISTS players (
    id UUID PRIMARY KEY,
    name TEXT NOT NULL,
    nickname TEXT,
    image_url TEXT,
    position TEXT,
    best_foot TEXT CHECK (best_foot IN ('left', 'right', 'both')),
    height INTEGER DEFAULT 0,
    weight INTEGER DEFAULT 0,
    club TEXT,
    -- Attributes as JSONB for flexibility
    attributes JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security (optional but recommended)
ALTER TABLE players ENABLE ROW LEVEL SECURITY;

-- Create a policy to allow public read access (adjust as needed)
CREATE POLICY "Allow public read access" ON players
    FOR SELECT TO public
    USING (true);

-- Insert statements
INSERT INTO players (id, name, nickname, image_url, position, best_foot, height, weight, club, attributes) VALUES
('f20b2aef-5846-46f4-aa5f-958efc8140aa', '안재윤', '', '', 'CM', 'both', 175, 70, '', '{"pace": 75, "shooting": 70, "passing": 82, "dribbling": 78, "defending": 65, "physical": 72}'),
('5ef9a9b7-8333-4bf5-b7d8-30d5b0e4131a', '박현영', '', '', 'ST', 'both', 180, 75, '', '{"pace": 85, "shooting": 88, "passing": 75, "dribbling": 83, "defending": 45, "physical": 78}'),
('75d8232c-73ab-4f96-8c07-e5a40c331599', '김산', '', '', '', 'both', 0, 0, '', NULL),
('b8068c0f-2c37-47d2-9338-fd98ad46eae3', '보첼로조슈아', '', '', '', 'both', 0, 0, '', NULL),
('55f6cdb4-df5b-449c-9c38-e2a0b541ba4a', '김영섭', '', '', '', 'both', 0, 0, '', NULL),
('00000000-0000-0000-0000-000000000040', '정철원', '', '', 'CM', 'both', 0, 0, '', NULL),
('add4843f-e4be-4868-9a6b-bd8e7a09ba7a', '안홍민', '', '', '', 'both', 0, 0, '', NULL),
('f24397ce-efe7-4253-8bc0-899893c740de', '김태인', '', '', '', 'both', 0, 0, '', NULL),
('c9be9c9d-b88c-4a9c-aa64-54f4fddafe97', '배준형', '', '', '', 'both', 0, 0, '', NULL),
('027cd453-e876-41d8-86b6-22593abf1c60', '이기정', '', '', '', 'both', 0, 0, '', NULL),
('c89a2806-e1be-4c4b-98de-48cb9e9cdc4d', '문성윤', '', '', '', 'both', 0, 0, '', NULL),
('af3839cb-2ce4-49a0-96f3-0f41f585a0bb', '남승민', '', '', '', 'both', 0, 0, '', NULL),
('30c4a4aa-d5d6-4c1b-bd3f-3fb0d5b9127b', '진준민', '', '', '', 'both', 0, 0, '', NULL),
('f34d4ea8-3517-4371-baae-04f261394847', '김용현(정비팀)', '', '', '', 'both', 0, 0, '', NULL),
('67e2f3fe-856a-4bde-b8b9-642c36956c80', '최세인', '', '', '', 'both', 0, 0, '', NULL),
('ce23d567-1be6-4133-be3c-529a82880816', '강예준', '', '', '', 'both', 0, 0, '', NULL),
('08b3fd28-3216-44be-9089-69139d4c5a3b', '이온조', '', '', '', 'both', 0, 0, '', NULL),
('8f57a804-8b7a-4255-ac89-e27e422aa00e', '유재훈', '', '', '', 'both', 0, 0, '', NULL),
('a374c3de-e9bf-4db1-aae8-e94bd603883c', '박상우', '', '', '', 'both', 0, 0, '', NULL),
('a0497a79-2b23-4654-8155-715ec526fbfd', '이현구(수사단)', '', '', '', 'both', 0, 0, '', NULL),
('23482ba0-639f-41ed-bf11-24f31a5c64d9', '성종원', '', '', '', 'both', 0, 0, '', NULL),
('c6b29028-329b-4e7f-a8d3-5e8fd669194c', '김범준(군경단)', '', '', '', 'both', 0, 0, '', NULL),
('326d0a76-dbfc-495a-86b2-94a633382146', '이승섭', '', '', '', 'both', 0, 0, '', NULL),
('22cf12f1-9a60-4c74-8ad3-3b268cc3942e', '최태성', '', '', '', 'both', 0, 0, '', NULL),
('69905e0f-2270-4535-9142-9631d25ba5b7', '함주현', '', '', '', 'both', 0, 0, '', NULL),
('9b6bef52-87ad-40a3-8fe6-362d2ca474f8', '박동윤', '', '', '', 'both', 0, 0, '', NULL),
('58ce2a84-8579-4e0c-a710-ec5dd70bfb5a', '김용현(데관팀)', '', '', '', 'both', 0, 0, '', NULL),
('22077be3-0f35-42f6-b33b-de3217430cfc', '유주형', '', '', '', 'both', 0, 0, '', NULL),
('00000000-0000-0000-0000-000000000029', '조영재', '', '', '', 'both', 0, 0, '', NULL),
('00000000-0000-0000-0000-000000000030', '최인우', '', 'https://www.fifaratings.com/wp-content/uploads/mohamed-salah-fc-rating-300x300.png', '', 'both', 0, 0, '', NULL),
('00000000-0000-0000-0000-000000000035', '김지민', '', '', '', 'both', 0, 0, '', NULL),
('00000000-0000-0000-0000-000000000040', '이형일', '', '', '', 'both', 0, 0, '', NULL),
('00000000-0000-0000-0000-000000000045', '최성민', '', '', '', 'both', 0, 0, '', NULL),

ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    nickname = EXCLUDED.nickname,
    image_url = EXCLUDED.image_url,
    position = EXCLUDED.position,
    best_foot = EXCLUDED.best_foot,
    height = EXCLUDED.height,
    weight = EXCLUDED.weight,
    club = EXCLUDED.club,
    attributes = EXCLUDED.attributes,
    updated_at = NOW();



-- Create a function to automatically update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger for auto-updating updated_at
DROP TRIGGER IF EXISTS update_players_updated_at ON players;
CREATE TRIGGER update_players_updated_at
    BEFORE UPDATE ON players
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
