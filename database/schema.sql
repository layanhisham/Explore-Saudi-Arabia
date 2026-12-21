-- Explore Saudi Arabia: MySQL schema
-- Rebuilt from the data design in the SDS (section 6.1) and the queries in the code.
CREATE DATABASE IF NOT EXISTS swproject CHARACTER SET utf8mb4;
USE swproject;

CREATE TABLE IF NOT EXISTS admin (
    Admin_ID   INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(30) NOT NULL,
    Last_Name  VARCHAR(30) NOT NULL,
    Email      VARCHAR(50) NOT NULL UNIQUE,
    Password   VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS tourist (
    Tourist_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(30) NOT NULL,
    Last_Name  VARCHAR(30) NOT NULL,
    Email      VARCHAR(50) NOT NULL UNIQUE,
    Password   VARCHAR(15) NOT NULL
);

CREATE TABLE IF NOT EXISTS place (
    Place_ID    INT AUTO_INCREMENT PRIMARY KEY,
    Name        VARCHAR(50) NOT NULL,
    City        VARCHAR(30) NOT NULL,
    Category    VARCHAR(20) NOT NULL,
    Price_Range VARCHAR(10) NOT NULL,
    image       LONGBLOB,
    Admin_ID    INT NULL,
    FOREIGN KEY (Admin_ID) REFERENCES admin (Admin_ID)
);

CREATE TABLE IF NOT EXISTS bookmark (
    Bookmark_ID INT AUTO_INCREMENT PRIMARY KEY,
    Tourist_ID  INT NOT NULL,
    Place_ID    INT NOT NULL,
    name        VARCHAR(50),
    category    VARCHAR(20),
    FOREIGN KEY (Tourist_ID) REFERENCES tourist (Tourist_ID),
    FOREIGN KEY (Place_ID) REFERENCES place (Place_ID)
);
