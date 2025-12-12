# FastAPI Calculator with PostgreSQL - IS218 Assignment

## 📋 Assignment Overview
This project demonstrates a complete development environment using Docker Compose for a FastAPI application with PostgreSQL database and pgAdmin for database management. The application manages users and their calculations, demonstrating SQL operations including CREATE, INSERT, SELECT, UPDATE, and DELETE.

## 🏗️ Project Structure
```
IS218/
├── app/
│   ├── __init__.py          # Package initialization
│   ├── main.py              # FastAPI application and endpoints
│   ├── database.py          # Database connection configuration
│   ├── models.py            # SQLAlchemy ORM models
│   └── schemas.py           # Pydantic schemas for validation
├── sql_scripts/
│   ├── 01_create_tables.sql # Table creation scripts
│   ├── 02_insert_records.sql # Data insertion scripts
│   ├── 03_query_data.sql    # Query examples
│   ├── 04_update_record.sql # Update operations
│   └── 05_delete_record.sql # Delete operations
├── docker-compose.yml       # Docker services configuration
├── Dockerfile               # FastAPI container definition
├── requirements.txt         # Python dependencies
├── .env                     # Environment variables
└── README.md               # This file
```

## 🚀 Getting Started

### Prerequisites
- Docker Desktop installed on your machine
- Git (for cloning the repository)
- Web browser for accessing pgAdmin and API docs

### Step 1: Clone and Navigate to Project
```bash
cd /Users/liam/Documents/IS218
```

### Step 2: Build and Start Services
```bash
docker-compose up --build
```

This command will:
- Build the FastAPI application container
- Pull PostgreSQL 15 image
- Pull pgAdmin 4 image
- Start all three services
- Create the `fastapi_db` database
- Automatically create tables based on SQLAlchemy models

### Step 3: Verify Services are Running

After running `docker-compose up --build`, you should see:
- ✅ FastAPI running on http://localhost:8000
- ✅ PostgreSQL running on localhost:5432
- ✅ pgAdmin running on http://localhost:5050

## 🔌 Access Points

### 1. FastAPI Application
- **URL**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs
- **Alternative Docs**: http://localhost:8000/redoc

### 2. pgAdmin (Database Management)
- **URL**: http://localhost:5050
- **Email**: admin@admin.com
- **Password**: admin

### 3. PostgreSQL Database
- **Host**: db (from within Docker) or localhost (from host machine)
- **Port**: 5432
- **Database**: fastapi_db
- **Username**: postgres
- **Password**: postgres

## 📊 Database Setup in pgAdmin

### Step 1: Access pgAdmin
1. Open browser and navigate to http://localhost:5050
2. Login with credentials:
   - Email: `admin@admin.com`
   - Password: `admin`

### Step 2: Register PostgreSQL Server
1. Right-click on "Servers" in the left panel
2. Select "Register" → "Server"
3. In the "General" tab:
   - Name: `FastAPI Database` (or any name you prefer)
4. In the "Connection" tab:
   - Host name/address: `db`
   - Port: `5432`
   - Maintenance database: `fastapi_db`
   - Username: `postgres`
   - Password: `postgres`
   - Save password: ✅ (check this)
5. Click "Save"

### Step 3: Access Query Tool
1. Expand "Servers" → "FastAPI Database" → "Databases" → "fastapi_db"
2. Right-click on `fastapi_db`
3. Select "Query Tool"

## 🗃️ SQL Operations

All SQL scripts are located in the `sql_scripts/` directory. Execute them in order using pgAdmin's Query Tool.

### (A) Create Tables
**File**: `sql_scripts/01_create_tables.sql`

```sql
-- Create users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create calculations table with foreign key to users
CREATE TABLE calculations (
    id SERIAL PRIMARY KEY,
    operation VARCHAR(20) NOT NULL,
    operand_a FLOAT NOT NULL,
    operand_b FLOAT NOT NULL,
    result FLOAT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```

**📸 Screenshot Required**: Show successful table creation with "Query returned successfully" message

---

### (B) Insert Records
**File**: `sql_scripts/02_insert_records.sql`

```sql
-- Insert users
INSERT INTO users (username, email) 
VALUES 
('alice', 'alice@example.com'), 
('bob', 'bob@example.com');

-- Insert calculations
INSERT INTO calculations (operation, operand_a, operand_b, result, user_id)
VALUES
('add', 2, 3, 5, 1),
('divide', 10, 2, 5, 1),
('multiply', 4, 5, 20, 2);
```

**📸 Screenshot Required**: Show "INSERT 0 2" for users and "INSERT 0 3" for calculations

---

### (C) Query Data
**File**: `sql_scripts/03_query_data.sql`

```sql
-- Retrieve all users
SELECT * FROM users;

-- Retrieve all calculations
SELECT * FROM calculations;

-- Join users and calculations
SELECT u.username, c.operation, c.operand_a, c.operand_b, c.result
FROM calculations c
JOIN users u ON c.user_id = u.id;
```

**📸 Screenshots Required**:
1. All users query result
2. All calculations query result
3. JOIN query showing username with calculation details

---

### (D) Update a Record
**File**: `sql_scripts/04_update_record.sql`

```sql
-- Update a calculation result
UPDATE calculations
SET result = 6
WHERE id = 1;

-- Verify the update
SELECT * FROM calculations WHERE id = 1;
```

**📸 Screenshot Required**: Show "UPDATE 1" message and the updated record with result = 6

---

### (E) Delete a Record
**File**: `sql_scripts/05_delete_record.sql`

```sql
-- Delete a calculation record
DELETE FROM calculations
WHERE id = 2;

-- Verify the deletion
SELECT * FROM calculations;
```

**📸 Screenshot Required**: Show "DELETE 1" message and remaining calculations (should show 2 records)

---

## 🔍 Understanding the Database Relationships

### One-to-Many Relationship
- **One User** can have **Many Calculations**
- The `user_id` column in the `calculations` table is a **foreign key** referencing `users.id`
- When a user is deleted (`ON DELETE CASCADE`), all their calculations are automatically deleted

### Foreign Key Benefits
1. **Data Integrity**: Can't create calculations for non-existent users
2. **Cascading Deletes**: Automatically cleans up related records
3. **Efficient Joins**: Easy to query user data with their calculations

## 🧪 Testing the FastAPI Endpoints

### Using Browser (Swagger UI)
1. Navigate to http://localhost:8000/docs
2. Try these endpoints:
   - `GET /users/` - List all users
   - `GET /calculations/` - List all calculations
   - `GET /users/{user_id}/calculations` - Get calculations for specific user

### Using curl (Terminal)
```bash
# Get all users
curl http://localhost:8000/users/

# Get all calculations
curl http://localhost:8000/calculations/

# Get health check
curl http://localhost:8000/health
```

## 📸 Required Screenshots Checklist

Create a Word document or PDF with the following screenshots:

- [ ] **Screenshot 1**: Docker Compose running successfully (terminal showing all services started)
- [ ] **Screenshot 2**: pgAdmin login page or dashboard
- [ ] **Screenshot 3**: PostgreSQL server connection in pgAdmin
- [ ] **Screenshot 4**: CREATE TABLE query execution (01_create_tables.sql)
- [ ] **Screenshot 5**: INSERT records execution (02_insert_records.sql)
- [ ] **Screenshot 6**: SELECT all users query result
- [ ] **Screenshot 7**: SELECT all calculations query result
- [ ] **Screenshot 8**: JOIN query result showing users with their calculations
- [ ] **Screenshot 9**: UPDATE calculation result execution
- [ ] **Screenshot 10**: DELETE calculation execution
- [ ] **Screenshot 11**: FastAPI documentation page (http://localhost:8000/docs)
- [ ] **Screenshot 12**: FastAPI health check response

## 🛠️ Useful Commands

### Docker Commands
```bash
# Start services (first time or after changes)
docker-compose up --build

# Start services (if already built)
docker-compose up

# Start in detached mode (background)
docker-compose up -d

# Stop services
docker-compose down

# Stop and remove volumes (fresh start)
docker-compose down -v

# View logs
docker-compose logs

# View logs for specific service
docker-compose logs web
docker-compose logs db
docker-compose logs pgadmin

# Execute SQL directly in PostgreSQL
docker exec -it fastapi_postgres psql -U postgres -d fastapi_db
```

### PostgreSQL CLI Commands (if needed)
```bash
# Connect to PostgreSQL container
docker exec -it fastapi_postgres psql -U postgres -d fastapi_db

# List tables
\dt

# Describe table structure
\d users
\d calculations

# Run SQL query
SELECT * FROM users;

# Exit psql
\q
```

## 🐛 Troubleshooting

### Issue: Can't connect to pgAdmin
- **Solution**: Ensure port 5050 is not in use by another application
- Check with: `lsof -i :5050` (macOS/Linux)

### Issue: Can't connect to PostgreSQL from pgAdmin
- **Solution**: Use hostname `db` (not `localhost`) when configuring server in pgAdmin
- This is the Docker service name defined in docker-compose.yml

### Issue: Tables already exist error
- **Solution**: Drop existing tables or use a fresh database
```sql
DROP TABLE IF EXISTS calculations CASCADE;
DROP TABLE IF EXISTS users CASCADE;
```

### Issue: Permission denied or connection refused
- **Solution**: Wait a few seconds for PostgreSQL to fully start
- Check service health: `docker-compose ps`

## 📝 Assignment Submission Checklist

### GitHub Repository
- [ ] Repository is public or shared with instructor
- [ ] Contains all project files (docker-compose.yml, SQL scripts, FastAPI code)
- [ ] README.md is complete and formatted
- [ ] .gitignore properly excludes unnecessary files

### Documentation
- [ ] Word document or PDF with all required screenshots
- [ ] Each screenshot has a caption explaining what it shows
- [ ] Screenshots are clear and readable
- [ ] Document includes brief explanations of each SQL operation

### Reflection Document
- [ ] Describes setup experience
- [ ] Discusses challenges encountered
- [ ] Explains understanding of database relationships
- [ ] Mentions key learnings from the assignment

## 🎓 Key Learning Outcomes

1. **Docker Compose**: Multi-container application orchestration
2. **FastAPI**: Modern Python web framework for APIs
3. **PostgreSQL**: Relational database management
4. **SQL Operations**: CRUD operations with foreign keys
5. **Database Relationships**: One-to-many relationships
6. **pgAdmin**: Visual database management
7. **ORM**: SQLAlchemy for Python-PostgreSQL interaction

## 📚 Additional Resources

- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [SQLAlchemy Documentation](https://docs.sqlalchemy.org/)
- [pgAdmin Documentation](https://www.pgadmin.org/docs/)

## 👤 Author
Student Name: Liam
Course: IS218
Date: December 8, 2025

## 📄 License
This project is for educational purposes as part of IS218 coursework.

---

**Good luck with your assignment! 🚀**
