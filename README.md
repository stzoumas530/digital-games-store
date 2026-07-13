# digital-games-store
# Digital Storefront Relational Database

A robust, fully automated MySQL relational database designed to simulate the backend architecture of a digital video game storefront. 

This project demonstrates advanced database administration concepts, including data integrity enforcement, automated business logic, and historical auditing, tested against a massive payload of realistic mock data.

##  Features

* **Relational Architecture:** Built with a fully interconnected schema (`Accounts`, `Developers`, `Publishers`, `Games`, `Library`, `Wishlist`) using
* `InnoDB` and strict Foreign Key constraints to ensure absolute data integrity.
* **Automated Business Logic (Triggers):** 
  * Features a custom `AFTER INSERT` trigger that automatically removes a game from a user's wishlist the exact millisecond it is added to their library.
* **Security & Auditing:** 
  * Implements a `SecurityLogs` archive table.
  * Uses a `BEFORE UPDATE` trigger as an invisible tripwire to automatically log and timestamp any changes to a user's email address.
* **Data Synthesis (Views):** Utilizes a custom `PlayerLibraryReport` View to instantly execute a multi-table `JOIN`, translating raw relational data into a clean, highly readable report of user ownership and hours played.
* **Scale Testing:** Engineered to handle high traffic and populated with over 1,000 rows of relational mock data to prove query efficiency and structural stability.

##  Tech Stack

* **Database Engine:** MySQL
* **Tools:** MySQL Workbench, DB Fiddle, Mockaroo
* **Techniques:** DDL, DML, Single-Statement Triggers, Views, Relational Schema Design

##  Database Schema Overview

The database is built on six core tables to establish a many-to-many relationship between users and software titles:
1. `Accounts`: Manages user credentials and timestamps.
2. `Games`: The central hub storing prices and release dates, linking titles to their creators.
3. `Developers` & `Publishers`: Independent tables linked to `Games` via Foreign Keys.
4. `Library`: A junction table tracking what accounts own what games, and their total hours played.
5. `Wishlist`: A junction table for tracking intended purchases.

##  How to Run

1. Clone this repository to your local machine.
2. Open your preferred SQL environment (e.g., MySQL Workbench) or a web-based compiler like [DB Fiddle](https://www.db-fiddle.com/) I have tested it on both.
3. Execute the `schema.sql` file first to build the tables, views, and triggers.
4. Execute the `mock_data.sql` file to populate the database with realistic test users and games. Dont mix the order of the rows.
5. Run the provided queries in `test_queries.sql` to observe the automated triggers and view the library reports in action.
