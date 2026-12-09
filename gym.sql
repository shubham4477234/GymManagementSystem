
-- =========================================
-- Gym Management System Database
-- Database: Gym
-- =========================================

-- =========================================
-- 1. User Information
-- =========================================

CREATE TABLE IF NOT EXISTS info (
    username VARCHAR(200) PRIMARY KEY,
    password VARCHAR(500) NOT NULL,
    name VARCHAR(100),
    prof INT,
    street VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(32),
    time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


-- =========================================
-- 2. Gym Plans
-- =========================================

CREATE TABLE IF NOT EXISTS plans (
    name VARCHAR(100) NOT NULL,
    exercise VARCHAR(100) NOT NULL,
    reps INT NOT NULL,
    sets INT NOT NULL,
    PRIMARY KEY (name, exercise)
) ENGINE=InnoDB;
CREATE INDEX idx_plans_name ON plans(name);

-- =========================================
-- 3. Receptionists
-- =========================================

CREATE TABLE IF NOT EXISTS receps (
    username VARCHAR(200) PRIMARY KEY,
    FOREIGN KEY (username)
        REFERENCES info(username)
) ENGINE=InnoDB;


-- =========================================
-- 4. Trainers
-- =========================================

CREATE TABLE IF NOT EXISTS trainors (
    username VARCHAR(200) PRIMARY KEY,
    FOREIGN KEY (username)
        REFERENCES info(username)
) ENGINE=InnoDB;


-- =========================================
-- 5. Members
-- =========================================

CREATE TABLE IF NOT EXISTS members (
    username VARCHAR(200) PRIMARY KEY,
    plan VARCHAR(100),
    trainor VARCHAR(200),

    FOREIGN KEY (username)
        REFERENCES info(username),

    FOREIGN KEY (plan)
        REFERENCES plans(name),

    FOREIGN KEY (trainor)
        REFERENCES trainors(username)
) ENGINE=InnoDB;


-- =========================================
-- 6. Member Progress
-- =========================================

CREATE TABLE IF NOT EXISTS progress (
    username VARCHAR(200),
    date DATE,
    daily_result VARCHAR(200),
    rate INT,
    time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (username, date),

    FOREIGN KEY (username)
        REFERENCES members(username)
) ENGINE=InnoDB;


-- =========================================
-- 7. Gym Equipment
-- =========================================

CREATE TABLE IF NOT EXISTS equip (
    name VARCHAR(100) PRIMARY KEY,
    count INT NOT NULL DEFAULT 0
) ENGINE=InnoDB;


-- =========================================
-- 8. Default Admin Account
-- =========================================

INSERT INTO info (
    username,
    password,
    name,
    prof,
    street,
    city,
    phone
)
VALUES (
    'eswar_123',
    '$5$rounds=535000$ajR8hAzSoSF.NhEs$MaLn1dbnXq9eu2W5Ge3c1ScAS9960yLBFv3aU9zaxc0',
    'Parameswar K',
    1,
    'Adarshnagar',
    'Anantapur',
    '9666585361'
);
