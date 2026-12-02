
-- 1. USERS TABLE
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    supabase_id VARCHAR(255) UNIQUE,
    firstname VARCHAR(255),
    surname VARCHAR(255),
    username TEXT,
    email TEXT NOT NULL,
    "createdAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. GROUPS TABLE
CREATE TABLE IF NOT EXISTS groups (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    invite_code VARCHAR(255),
    owner_id INTEGER NOT NULL REFERENCES users(id),
    "createdAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. GROUP MEMBERS TABLE
CREATE TABLE IF NOT EXISTS group_members (
    id SERIAL PRIMARY KEY,
    group_id INTEGER NOT NULL REFERENCES groups(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    role VARCHAR(255) DEFAULT 'member',
    "createdAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. QUIZZES TABLE
CREATE TABLE IF NOT EXISTS quizzes (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    category VARCHAR(255) NOT NULL DEFAULT 'General',
    group_id INTEGER NOT NULL REFERENCES groups(id),
    creator_id INTEGER NOT NULL REFERENCES users(id),
    questions TEXT NOT NULL,
    "createdAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. QUIZ RESULTS TABLE
CREATE TABLE IF NOT EXISTS quiz_results (
    id SERIAL PRIMARY KEY,
    quiz_id INTEGER NOT NULL REFERENCES quizzes(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    score INTEGER NOT NULL,
    total_questions INTEGER NOT NULL,
    "createdAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

//## relations



-- GROUPS -> USERS
ALTER TABLE groups
ADD CONSTRAINT fk_groups_owner
FOREIGN KEY (owner_id) REFERENCES users(id);

-- GROUP_MEMBERS -> USERS
ALTER TABLE group_members
ADD CONSTRAINT fk_group_members_user
FOREIGN KEY (user_id) REFERENCES users(id);

-- GROUP_MEMBERS -> GROUPS
ALTER TABLE group_members
ADD CONSTRAINT fk_group_members_group
FOREIGN KEY (group_id) REFERENCES groups(id);

-- QUIZZES -> GROUPS
ALTER TABLE quizzes
ADD CONSTRAINT fk_quizzes_group
FOREIGN KEY (group_id) REFERENCES groups(id);

-- QUIZZES -> USERS
ALTER TABLE quizzes
ADD CONSTRAINT fk_quizzes_creator
FOREIGN KEY (creator_id) REFERENCES users(id);

-- QUIZ_RESULTS -> QUIZZES
ALTER TABLE quiz_results
ADD CONSTRAINT fk_quiz_results_quiz
FOREIGN KEY (quiz_id) REFERENCES quizzes(id);

-- QUIZ_RESULTS -> USERS
ALTER TABLE quiz_results
ADD CONSTRAINT fk_quiz_results_user
FOREIGN KEY (user_id) REFERENCES users(id);


ALTER TABLE group_members
ADD CONSTRAINT unique_group_user
UNIQUE (group_id, user_id);