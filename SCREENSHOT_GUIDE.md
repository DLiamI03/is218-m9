# Screenshot Guide for IS218 Assignment

This document provides detailed instructions on what screenshots to capture and how to organize them for your assignment submission.

---

## 📸 Required Screenshots

### Screenshot 1: Docker Compose Build and Startup
**What to capture**: Terminal window showing `docker-compose up --build`

**When to take it**: After running the command, wait until you see all services are running

**Should show**:
- Building web service
- Creating network
- Creating volumes
- Starting containers
- "Application startup complete" message

**Caption**: "Docker Compose successfully building and starting all services (FastAPI, PostgreSQL, pgAdmin)"

---

### Screenshot 2: Docker Compose Services Running
**What to capture**: Terminal showing all services running without errors

**Should show**:
- web_1 logs showing FastAPI running on 0.0.0.0:8000
- db_1 logs showing database system is ready
- pgadmin_1 logs showing pgAdmin started

**Caption**: "All Docker services running successfully"

---

### Screenshot 3: pgAdmin Login Page
**What to capture**: Browser window at http://localhost:5050 showing pgAdmin login

**Should show**:
- pgAdmin 4 logo
- Email and password fields
- Login button

**Caption**: "pgAdmin 4 web interface accessible at localhost:5050"

---

### Screenshot 4: pgAdmin Dashboard/Home
**What to capture**: pgAdmin interface after successful login

**Should show**:
- pgAdmin navigation panel on the left
- Main dashboard area
- Servers node visible

**Caption**: "pgAdmin dashboard after successful login"

---

### Screenshot 5: PostgreSQL Server Registration
**What to capture**: The "Register - Server" dialog in pgAdmin

**Should show**:
- Connection tab with filled details:
  - Host: db
  - Port: 5432
  - Maintenance database: fastapi_db
  - Username: postgres

**Caption**: "Registering PostgreSQL server connection in pgAdmin using Docker service name 'db'"

---

### Screenshot 6: Connected to Database
**What to capture**: pgAdmin left panel showing expanded server and database

**Should show**:
- Servers → FastAPI Database (or your server name)
- Databases → fastapi_db
- Schemas → public → Tables node

**Caption**: "Successfully connected to fastapi_db database"

---

### Screenshot 7: Query Tool Window
**What to capture**: Empty Query Tool before running any queries

**Should show**:
- Query editor area at top
- Output/Messages panel at bottom
- Execute button visible

**Caption**: "pgAdmin Query Tool ready for SQL execution"

---

### Screenshot 8: CREATE TABLE - users
**What to capture**: Query Tool showing CREATE TABLE users execution

**Should show**:
- SQL query in editor area
- "Query returned successfully: X rows affected" in Messages tab
- Execution time

**Caption**: "Successfully created users table with PRIMARY KEY and UNIQUE constraints"

---

### Screenshot 9: CREATE TABLE - calculations
**What to capture**: Query Tool showing CREATE TABLE calculations execution

**Should show**:
- SQL query with FOREIGN KEY constraint visible
- Success message
- Execution time

**Caption**: "Successfully created calculations table with FOREIGN KEY referencing users table"

---

### Screenshot 10: Tables Created Verification
**What to capture**: Tables list in pgAdmin showing both tables

**Should show**:
- Schemas → public → Tables expanded
- users table visible
- calculations table visible

**Caption**: "Both users and calculations tables successfully created in database"

---

### Screenshot 11: INSERT INTO users
**What to capture**: Query Tool showing INSERT users execution

**Should show**:
- INSERT query inserting alice and bob
- "INSERT 0 2" in Messages tab
- Execution time

**Caption**: "Successfully inserted 2 users (alice and bob) into users table"

---

### Screenshot 12: INSERT INTO calculations
**What to capture**: Query Tool showing INSERT calculations execution

**Should show**:
- INSERT query with 3 calculations
- "INSERT 0 3" in Messages tab
- Execution time

**Caption**: "Successfully inserted 3 calculations linked to users via foreign key"

---

### Screenshot 13: SELECT * FROM users
**What to capture**: Query Tool showing SELECT all users results

**Should show**:
- SELECT query in editor
- Data Output tab showing:
  - id, username, email, created_at columns
  - 2 rows (alice and bob)
- All data clearly visible

**Caption**: "Query results showing all users in the database"

---

### Screenshot 14: SELECT * FROM calculations
**What to capture**: Query Tool showing SELECT all calculations results

**Should show**:
- SELECT query in editor
- Data Output showing:
  - id, operation, operand_a, operand_b, result, timestamp, user_id columns
  - 3 rows of calculation data
- Foreign key values (user_id) visible

**Caption**: "Query results showing all calculations with foreign key references"

---

### Screenshot 15: JOIN Query
**What to capture**: Query Tool showing JOIN query results

**Should show**:
- JOIN query in editor
- Data Output showing:
  - username, operation, operand_a, operand_b, result
  - Combined data from both tables
  - alice's calculations and bob's calculations

**Caption**: "JOIN query results showing usernames with their associated calculations"

---

### Screenshot 16: UPDATE Query Execution
**What to capture**: Query Tool showing UPDATE execution

**Should show**:
- UPDATE query changing result where id = 1
- "UPDATE 1" in Messages tab
- Execution time

**Caption**: "Successfully updated calculation result from 5 to 6 for record id = 1"

---

### Screenshot 17: UPDATE Verification
**What to capture**: Query Tool showing SELECT after UPDATE

**Should show**:
- SELECT query for id = 1
- Data Output showing the updated result (6 instead of 5)
- Other fields unchanged

**Caption**: "Verification query confirming the update was successful"

---

### Screenshot 18: DELETE Query Execution
**What to capture**: Query Tool showing DELETE execution

**Should show**:
- DELETE query removing record id = 2
- "DELETE 1" in Messages tab
- Execution time

**Caption**: "Successfully deleted calculation record with id = 2"

---

### Screenshot 19: DELETE Verification
**What to capture**: Query Tool showing SELECT after DELETE

**Should show**:
- SELECT * FROM calculations
- Data Output showing only 2 remaining records
- Record id = 2 is missing

**Caption**: "Verification query showing record was successfully deleted (2 records remain)"

---

### Screenshot 20: FastAPI Root Endpoint
**What to capture**: Browser at http://localhost:8000

**Should show**:
- JSON response with welcome message
- Database: PostgreSQL
- Version info

**Caption**: "FastAPI application root endpoint responding successfully"

---

### Screenshot 21: FastAPI Documentation
**What to capture**: Browser at http://localhost:8000/docs

**Should show**:
- Swagger UI interface
- List of all API endpoints:
  - GET /users/
  - POST /users/
  - GET /calculations/
  - POST /calculations/
  - PUT /calculations/{calc_id}
  - DELETE /calculations/{calc_id}
  - etc.

**Caption**: "FastAPI automatic interactive API documentation (Swagger UI)"

---

### Screenshot 22: FastAPI Health Check
**What to capture**: Browser showing health check endpoint response

**Should show**:
- GET /health endpoint in Swagger UI
- Response showing:
  - status: healthy
  - database: connected

**Caption**: "FastAPI health check confirming database connection is active"

---

### Screenshot 23: CASCADE DELETE Demo (Optional Bonus)
**What to capture**: Query Tool showing deletion of a user and automatic deletion of their calculations

**Should show**:
- DELETE FROM users WHERE id = 2
- "DELETE 1" message
- Follow-up SELECT showing bob's calculations are also gone

**Caption**: "Demonstrating CASCADE DELETE - deleting user bob automatically deleted his associated calculations"

---

### Screenshot 24: Docker ps Command (Optional)
**What to capture**: Terminal showing `docker-compose ps` or `docker ps`

**Should show**:
- List of running containers
- All three containers (fastapi_app, fastapi_postgres, fastapi_pgadmin)
- Status showing "Up"
- Port mappings

**Caption**: "Docker containers running status verification"

---

## 📋 Organizing Screenshots in Word Document

### Suggested Structure:

```
IS218 Assignment - Docker Compose with FastAPI and PostgreSQL
Student Name: [Your Name]
Date: December 8, 2025

===========================================
SECTION 1: ENVIRONMENT SETUP
===========================================

Screenshot 1: Docker Compose Build
[Insert screenshot]
Caption: [Copy caption from above]

Screenshot 2: Services Running
[Insert screenshot]
Caption: [Copy caption from above]

Screenshot 3-7: pgAdmin Setup
[Insert screenshots]
Captions: [Copy captions from above]

===========================================
SECTION 2: CREATE TABLES (Part A)
===========================================

Screenshot 8-10: Table Creation
[Insert screenshots]
Captions: [Copy captions from above]

Brief Explanation:
These screenshots demonstrate creating two related tables:
- users table: Stores user information
- calculations table: Stores calculations with a foreign key to users
The foreign key relationship ensures data integrity...

===========================================
SECTION 3: INSERT RECORDS (Part B)
===========================================

Screenshot 11-12: Data Insertion
[Insert screenshots]
Captions: [Copy captions from above]

Brief Explanation:
These screenshots show inserting sample data. Users must be inserted first
due to the foreign key constraint in the calculations table...

===========================================
SECTION 4: QUERY DATA (Part C)
===========================================

Screenshot 13-15: Data Retrieval
[Insert screenshots]
Captions: [Copy captions from above]

Brief Explanation:
The JOIN query demonstrates the relationship between tables by combining
data from users and calculations. This shows how foreign keys enable...

===========================================
SECTION 5: UPDATE RECORD (Part D)
===========================================

Screenshot 16-17: Data Update
[Insert screenshots]
Captions: [Copy captions from above]

Brief Explanation:
The UPDATE operation modifies existing data. The WHERE clause is crucial
to specify which record to update...

===========================================
SECTION 6: DELETE RECORD (Part E)
===========================================

Screenshot 18-19: Data Deletion
[Insert screenshots]
Captions: [Copy captions from above]

Brief Explanation:
The DELETE operation removes records. Again, the WHERE clause is essential...

===========================================
SECTION 7: FASTAPI INTEGRATION
===========================================

Screenshot 20-22: FastAPI Endpoints
[Insert screenshots]
Captions: [Copy captions from above]

Brief Explanation:
FastAPI provides a modern web API on top of our database. The automatic
documentation makes it easy to test endpoints...

===========================================
CONCLUSION
===========================================

Summary:
This assignment demonstrated the complete setup of a Docker-based
development environment with FastAPI, PostgreSQL, and pgAdmin.
Key learnings include:
1. Container orchestration with Docker Compose
2. SQL CRUD operations
3. Database relationships and foreign keys
4. Modern API development with FastAPI

Challenges faced: [Brief list]
Key takeaways: [Brief list]
```

---

## 💡 Tips for Quality Screenshots

### General Tips:
1. **Use full screen or maximize windows** for clarity
2. **Hide unnecessary tabs/windows** to reduce clutter
3. **Ensure text is readable** - don't zoom out too much
4. **Include relevant UI elements** (buttons, menus, status bars)
5. **Wait for operations to complete** before capturing

### For pgAdmin:
- Expand the Query Editor if needed
- Make sure both query and results are visible
- Include the Messages tab when showing success messages
- Use F5 or Execute button (visible in screenshot)

### For Terminal:
- Use a readable font size
- Include the command you typed
- Show the complete output
- Clear the terminal before important commands

### For Browser:
- Include the full URL in address bar
- Show the complete response/page
- Make sure JSON is formatted (usually automatic)

---

## ✅ Final Checklist

Before submitting your document:

- [ ] All 22+ screenshots captured
- [ ] Each screenshot has a descriptive caption
- [ ] Screenshots are organized in logical sections
- [ ] Brief explanations accompany each section
- [ ] Screenshots are clear and readable
- [ ] Student name and date on document
- [ ] Document is saved as PDF or DOCX
- [ ] File is properly named (e.g., "IS218_Assignment_YourName.pdf")

---

## 🎯 Grading Rubric Reference

Your screenshots should demonstrate:

1. **Completeness** (20 points)
   - All required SQL operations shown
   - All services running correctly

2. **Functionality** (30 points)
   - Successful table creation
   - Successful data manipulation
   - Working foreign key relationships

3. **Documentation Quality** (20 points)
   - Clear screenshots
   - Descriptive captions
   - Organized presentation

4. **Understanding** (30 points)
   - Explanations show comprehension
   - Correct SQL syntax
   - Proper use of relationships

---

**Good luck! 🚀**
