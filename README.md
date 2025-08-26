# personal-notes-manager-164191-164202

Notes Database (MySQL)
- Purpose: Stores notes for the Personal Notes Manager application.
- Schema: Provided in notes_database/schema.sql with a single table `notes`:
  - id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY
  - title VARCHAR(255) NOT NULL
  - content MEDIUMTEXT NOT NULL
  - created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
  - updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP

How to start locally inside the container workspace:
1) Run the database startup script:
   cd notes_database
   bash startup.sh
   - This will start MySQL on port 5000, create database and users, and apply schema.sql.

2) Verify connection:
   source db_visualizer/mysql.env
   node db_visualizer/server.js --host 0.0.0.0

3) Connect using CLI:
   $(cat notes_database/db_connection.txt)

Environment variables for dependent services (do not hardcode; set via .env):
- MYSQL_URL
- MYSQL_USER
- MYSQL_PASSWORD
- MYSQL_DB
- MYSQL_PORT
These are written to notes_database/db_visualizer/mysql.env for convenience. Other containers should read them via their own .env.