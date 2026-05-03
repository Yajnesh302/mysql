-- Create the database
CREATE DATABASE IF NOT EXISTS filesharedb;
USE filesharedb;

-- Create Users table (Admins)
-- The admin user is defined by their Active Directory PC Number
CREATE TABLE IF NOT EXISTS Users (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    PcNumber VARCHAR(100) NOT NULL UNIQUE,
    Role VARCHAR(20) NOT NULL -- 'admin' or 'user'
);

-- Insert default admin user (change '12345' to your actual Admin PC Number from AD)
INSERT INTO Users (PcNumber, Role) 
VALUES ('12345', 'admin');

-- Create Folders table
CREATE TABLE IF NOT EXISTS Folders (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Create Files table
CREATE TABLE IF NOT EXISTS Files (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FolderId INT NOT NULL,
    FileName VARCHAR(255) NOT NULL,
    SavedName VARCHAR(255) NOT NULL, -- To avoid conflicts on disk
    ContentType VARCHAR(100),
    UploadedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (FolderId) REFERENCES Folders(Id) ON DELETE CASCADE
);
