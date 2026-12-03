-- Antonio Mora 008749101

-- Step 1
DROP DATABASE IF EXISTS bank;
CREATE DATABASE bank;
USE bank;

-- Step 2
CREATE TABLE bank.user (
    email VARCHAR(255) PRIMARY KEY,
    password VARCHAR(255),
    name VARCHAR(255),
    date_of_birth VARCHAR(50),
    address VARCHAR(255),
    type VARCHAR(50)
);

CREATE TABLE bank.celebrity (
    email VARCHAR(255) PRIMARY KEY,
    website VARCHAR(255),
    kind VARCHAR(255),
    FOREIGN KEY (email) REFERENCES bank.user(email)
);

CREATE TABLE bank.blurt (
    blurtid INT,
    email VARCHAR(255),
    text TEXT,
    location VARCHAR(255),
    time VARCHAR(50),
    PRIMARY KEY (email, blurtid),
    FOREIGN KEY (email) REFERENCES bank.user(email)
);

CREATE TABLE bank.hobby (
    email VARCHAR(255),
    hobby VARCHAR(255),
    PRIMARY KEY (email, hobby),
    FOREIGN KEY (email) REFERENCES bank.user(email)
);

CREATE TABLE bank.follow (
    follower VARCHAR(255),
    followee VARCHAR(255),
    PRIMARY KEY (follower, followee),
    FOREIGN KEY (follower) REFERENCES bank.user(email),
    FOREIGN KEY (followee) REFERENCES bank.user(email)
);

CREATE TABLE bank.vendor (
    id INT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE bank.vendor_ambassador (
    vendorid INT,
    email VARCHAR(255),
    PRIMARY KEY (vendorid, email),
    FOREIGN KEY (vendorid) REFERENCES bank.vendor(id),
    FOREIGN KEY (email) REFERENCES bank.celebrity(email)
);

CREATE TABLE bank.topic (
    id INT PRIMARY KEY,
    description TEXT
);

CREATE TABLE bank.vendor_topics (
    vendorid INT,
    topicid INT,
    PRIMARY KEY (vendorid, topicid),
    FOREIGN KEY (vendorid) REFERENCES bank.vendor(id),
    FOREIGN KEY (topicid) REFERENCES bank.topic(id)
);

CREATE TABLE bank.blurt_analysis (
    email VARCHAR(255),
    blurtid INT,
    topicid INT,
    confidence FLOAT,
    sentiment INT,
    PRIMARY KEY (email, blurtid, topicid),
    FOREIGN KEY (email, blurtid) REFERENCES bank.blurt(email, blurtid),
    FOREIGN KEY (topicid) REFERENCES bank.topic(id)
);

CREATE TABLE bank.advertisement (
    id INT PRIMARY KEY,
    content TEXT,
    vendorid INT,
    FOREIGN KEY (vendorid) REFERENCES bank.vendor(id)
);

CREATE TABLE bank.user_ad (
    email VARCHAR(255),
    adid INT,
    PRIMARY KEY (email, adid),
    FOREIGN KEY (email) REFERENCES bank.user(email),
    FOREIGN KEY (adid) REFERENCES bank.advertisement(id)
);

-- Step 3
SET FOREIGN_KEY_CHECKS = 0;
SET GLOBAL local_infile = 1;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/user.csv'
IGNORE INTO TABLE bank.user FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/celebrity.csv'
IGNORE INTO TABLE bank.celebrity FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/blurt.csv'
IGNORE INTO TABLE bank.blurt FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/hobby.csv'
IGNORE INTO TABLE bank.hobby FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/follow.csv'
IGNORE INTO TABLE bank.follow FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/vendor.csv'
IGNORE INTO TABLE bank.vendor FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/vendor_ambassador.csv'
IGNORE INTO TABLE bank.vendor_ambassador FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/topic.csv'
IGNORE INTO TABLE bank.topic FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/vendor_topic.csv'
IGNORE INTO TABLE bank.vendor_topics FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/blurt_analysis.csv'
IGNORE INTO TABLE bank.blurt_analysis FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/advertisement.csv'
IGNORE INTO TABLE bank.advertisement FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

-- LOAD DATA LOCAL INFILE '/Users/amora3132000/Downloads/data_updated/user_ad.csv'
IGNORE INTO TABLE bank.user_ad FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;

SET FOREIGN_KEY_CHECKS = 1;