-- TEST 1: The Custom View
-- Instantly executes a multi-table JOIN to show a readable report of users, emails, games owned, and playtime.
SELECT * FROM PlayerLibraryReport;


-- TEST 2: The Wishlist Automation Trigger
-- First, let's artificially add a game to Account 1's wishlist (GameID 50).
INSERT IGNORE INTO Wishlist (AccountID, GameID) VALUES (1, 50);

-- Next, Account 1 "purchases" Game 50 and adds it to their Library.
-- Because of our AFTER INSERT Trigger, this should instantly and invisibly delete the Wishlist row we just made.
INSERT IGNORE INTO Library (AccountID, GameID, HoursPlayed) VALUES (1, 50, 0.00);

-- Let's check the Wishlist to prove Game 50 is completely gone for Account 1.
-- (If the trigger worked, this will return 0 results).
SELECT * FROM Wishlist WHERE AccountID = 1 AND GameID = 50;


-- TEST 3: The Security Audit Trigger
-- Account 1 decides to update their email address (or gets hacked).
UPDATE Accounts 
SET Email = 'new_secure_email@cybersecurity.com' 
WHERE AccountID = 1;

-- Check the hidden security logs to see the permanent historical record of the change.
-- This will show exactly who changed it, what the old email was, what the new email is, and the exact timestamp.
SELECT * FROM SecurityLogs;
