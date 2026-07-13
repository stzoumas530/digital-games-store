-- Create Tables Steam Project
-- 1. THE TABLES (with InnoDB to enforce your foreign keys)
CREATE TABLE Accounts (
    AccountID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50),
    Email VARCHAR(50),
    DateCreated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


CREATE TABLE Developers (
    DeveloperID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    StudioName VARCHAR(50)
) ENGINE=InnoDB;


CREATE TABLE Publishers (
    PublisherID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    PublisherName VARCHAR(50)
) ENGINE=InnoDB;


-- STREAMING_CHUNK:Defining the dependent tables with Foreign Keys...
CREATE TABLE Games (
    GameID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255),
    DeveloperID INT UNSIGNED,
    PublisherID INT UNSIGNED,
    ReleaseDate DATE,
    Price DECIMAL(6,2),
    CONSTRAINT FK_Games_Developers FOREIGN KEY (DeveloperID) REFERENCES Developers(DeveloperID),
    CONSTRAINT FK_Games_Publishers FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID)
) ENGINE=InnoDB;


CREATE TABLE Wishlist (
    AccountID INT UNSIGNED,
    GameID INT UNSIGNED,
    DateAdded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_Wishlist PRIMARY KEY (AccountID, GameID),
    CONSTRAINT FK_Wishlist_Accounts FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    CONSTRAINT FK_Wishlist_Games FOREIGN KEY (GameID) REFERENCES Games(GameID) 
) ENGINE=InnoDB;


CREATE TABLE Library (
    AccountID INT UNSIGNED,
    GameID INT UNSIGNED,
    PurchaseDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    HoursPlayed DECIMAL(7,2) DEFAULT 0.00,
    CONSTRAINT PK_Library PRIMARY KEY (AccountID, GameID),
    CONSTRAINT FK_Library_Accounts FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    CONSTRAINT FK_Library_Games FOREIGN KEY (GameID) REFERENCES Games(GameID)
) ENGINE=InnoDB;


-- STREAMING_CHUNK:Defining the automated logging table...
CREATE TABLE SecurityLogs (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT UNSIGNED,
    OldEmail VARCHAR(50),
    NewEmail VARCHAR(50),
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;



-- STREAMING_CHUNK:Creating the View and Triggers...
-- 2. THE ADVANCED FEATURES (View and Triggers)


-- The View (Saved Report)
CREATE VIEW PlayerLibraryReport AS
SELECT Accounts.Username, Accounts.Email, Games.Title AS 'Game Owned', Library.HoursPlayed
FROM Accounts 
LEFT JOIN Library ON Accounts.AccountID = Library.AccountID
LEFT JOIN Games ON Library.GameID = Games.GameID;


-- The Trigger (Security Tripwire - Single Statement)
CREATE TRIGGER LogEmailChange
BEFORE UPDATE ON Accounts
FOR EACH ROW
INSERT INTO SecurityLogs (AccountID, OldEmail, NewEmail)
SELECT OLD.AccountID, OLD.Email, NEW.Email
FROM DUAL
WHERE OLD.Email != NEW.Email;


-- The Trigger (Auto-remove from Wishlist - Single Statement)
CREATE TRIGGER AutoRemoveFromWishlist
AFTER INSERT ON Library
FOR EACH ROW
DELETE FROM Wishlist 
WHERE AccountID = NEW.AccountID AND GameID = NEW.GameID;
