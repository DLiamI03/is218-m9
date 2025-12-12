# System Architecture & Database Schema

This document provides visual representations of the system architecture and database design.

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                     Docker Compose Network                       │
│                      (fastapi_network)                           │
│                                                                   │
│  ┌──────────────────┐  ┌──────────────────┐  ┌───────────────┐ │
│  │   FastAPI Web    │  │   PostgreSQL     │  │    pgAdmin    │ │
│  │   Application    │  │    Database      │  │  Web Interface│ │
│  │                  │  │                  │  │               │ │
│  │  Port: 8000      │  │  Port: 5432      │  │  Port: 5050   │ │
│  │  Container: web  │  │  Container: db   │  │  Container:   │ │
│  │                  │  │                  │  │    pgadmin    │ │
│  │  - FastAPI       │  │  - Postgres 15   │  │  - Web UI     │ │
│  │  - Uvicorn       │  │  - fastapi_db    │  │  - Query Tool │ │
│  │  - SQLAlchemy    │  │                  │  │               │ │
│  └────────┬─────────┘  └────────▲─────────┘  └───────▲───────┘ │
│           │                     │                     │          │
│           └─────────────────────┴─────────────────────┘          │
│              Database Connection via SQLAlchemy ORM              │
└─────────────────────────────────────────────────────────────────┘
           │                     │                     │
           │                     │                     │
    ┌──────▼──────┐      ┌──────▼──────┐      ┌──────▼──────┐
    │ localhost:  │      │ localhost:  │      │ localhost:  │
    │    8000     │      │    5432     │      │    5050     │
    │             │      │             │      │             │
    │  FastAPI    │      │ PostgreSQL  │      │   pgAdmin   │
    │   Docs      │      │   Direct    │      │   Login     │
    └─────────────┘      └─────────────┘      └─────────────┘
```

## 🗄️ Database Schema

### Entity Relationship Diagram

```
┌─────────────────────────┐
│        users            │
├─────────────────────────┤
│ 🔑 id (SERIAL PK)       │
│ 📝 username (VARCHAR)   │
│ 📧 email (VARCHAR)      │
│ 📅 created_at (TIMESTAMP)│
└───────────┬─────────────┘
            │
            │ One-to-Many
            │ (1 user has many calculations)
            │
            ▼
┌─────────────────────────┐
│    calculations         │
├─────────────────────────┤
│ 🔑 id (SERIAL PK)       │
│ ⚙️  operation (VARCHAR) │
│ 🔢 operand_a (FLOAT)    │
│ 🔢 operand_b (FLOAT)    │
│ 🔢 result (FLOAT)       │
│ 📅 timestamp (TIMESTAMP)│
│ 🔗 user_id (FK) ────────┼──► users.id
└─────────────────────────┘     ON DELETE CASCADE
```

### Detailed Schema

#### `users` Table
```sql
Column       Type          Constraints
─────────────────────────────────────────
id           SERIAL        PRIMARY KEY
username     VARCHAR(50)   NOT NULL, UNIQUE
email        VARCHAR(100)  NOT NULL, UNIQUE
created_at   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
```

**Indexes:**
- Primary key on `id`
- Unique constraint on `username`
- Unique constraint on `email`

**Relationships:**
- Has many `calculations` (one-to-many)

---

#### `calculations` Table
```sql
Column       Type          Constraints
─────────────────────────────────────────
id           SERIAL        PRIMARY KEY
operation    VARCHAR(20)   NOT NULL
operand_a    FLOAT         NOT NULL
operand_b    FLOAT         NOT NULL
result       FLOAT         NOT NULL
timestamp    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
user_id      INTEGER       NOT NULL, FOREIGN KEY → users(id)
```

**Indexes:**
- Primary key on `id`
- Foreign key on `user_id`

**Relationships:**
- Belongs to `users` (many-to-one)
- Cascade delete: If user deleted, all their calculations are deleted

---

## 🔄 Data Flow

### Creating a Calculation

```
┌─────────┐     HTTP POST      ┌──────────┐     SQL INSERT    ┌──────────┐
│         │ ──────────────────► │          │ ───────────────► │          │
│ Client  │   /calculations/    │ FastAPI  │  with user_id    │PostgreSQL│
│ Browser │   (JSON data)       │   App    │  foreign key     │ Database │
│         │ ◄────────────────── │          │ ◄─────────────── │          │
└─────────┘    JSON response    └──────────┘   Return record  └──────────┘
                201 Created         │ ▲
                                    │ │
                                    ▼ │
                              ┌──────────┐
                              │SQLAlchemy│
                              │   ORM    │
                              └──────────┘
```

### Query with JOIN

```
┌─────────┐    HTTP GET       ┌──────────┐      SQL JOIN     ┌──────────┐
│         │ ────────────────► │          │ ────────────────► │          │
│ pgAdmin │ SELECT with JOIN  │PostgreSQL│  users + calcs   │  Query   │
│ Client  │                   │ Engine   │  combined data   │ Executor │
│         │ ◄──────────────── │          │ ◄──────────────── │          │
└─────────┘   Result Set      └──────────┘   Joined rows    └──────────┘
             (2D table)
```

## 🎯 Foreign Key Constraint

### Referential Integrity

```
Calculation Record Insertion:
─────────────────────────────

Step 1: Check if user_id exists
┌─────────────────┐
│ New Calculation │
│ user_id = 1     │
└────────┬────────┘
         │
         ▼
    ┌────────┐
    │ Verify │──► Check users table for id = 1
    └───┬────┘
        │
    ┌───▼────┐
    │ Exists?│
    └───┬────┘
        │
    ┌───▼────────────────────────────┐
    │  YES: Allow insertion ✅       │
    │  NO:  Reject with error ❌     │
    └────────────────────────────────┘
```

### Cascade Delete

```
Deleting a User:
────────────────

DELETE FROM users WHERE id = 1;

┌──────────────┐
│  users       │
│  id = 1      │  ┌─────────────────────────────┐
│  (alice)     │  │  ON DELETE CASCADE          │
└──────┬───────┘  │  automatically triggered    │
       │          └─────────────────────────────┘
       │ Deleted
       ▼
┌──────────────────┐
│  calculations    │   ┌────────────────────────┐
│  user_id = 1     │   │ All alice's            │
│  (3 records)     │──►│ calculations           │
└──────────────────┘   │ automatically deleted  │
    Automatically      └────────────────────────┘
    deleted ✅
```

## 📊 Sample Data Flow

### Scenario: Alice performs calculations

```
Step 1: Insert User
────────────────────
INSERT INTO users (username, email)
VALUES ('alice', 'alice@example.com');

Result: id = 1

┌────┬──────────┬────────────────────┬─────────────┐
│ id │ username │ email              │ created_at  │
├────┼──────────┼────────────────────┼─────────────┤
│ 1  │ alice    │ alice@example.com  │ 2025-12-08  │
└────┴──────────┴────────────────────┴─────────────┘


Step 2: Insert Calculations
────────────────────────────
INSERT INTO calculations (operation, operand_a, operand_b, result, user_id)
VALUES ('add', 2, 3, 5, 1);

INSERT INTO calculations (operation, operand_a, operand_b, result, user_id)
VALUES ('divide', 10, 2, 5, 1);

┌────┬───────────┬──────────┬──────────┬────────┬─────────┐
│ id │ operation │ operand_a│ operand_b│ result │ user_id │
├────┼───────────┼──────────┼──────────┼────────┼─────────┤
│ 1  │ add       │ 2        │ 3        │ 5      │ 1       │
│ 2  │ divide    │ 10       │ 2        │ 5      │ 1       │
└────┴───────────┴──────────┴──────────┴────────┴─────────┘


Step 3: Query with JOIN
────────────────────────
SELECT u.username, c.operation, c.operand_a, c.operand_b, c.result
FROM calculations c
JOIN users u ON c.user_id = u.id;

Result:
┌──────────┬───────────┬──────────┬──────────┬────────┐
│ username │ operation │ operand_a│ operand_b│ result │
├──────────┼───────────┼──────────┼──────────┼────────┤
│ alice    │ add       │ 2        │ 3        │ 5      │
│ alice    │ divide    │ 10       │ 2        │ 5      │
└──────────┴───────────┴──────────┴──────────┴────────┘
```

## 🔌 API Endpoints Architecture

### RESTful Design

```
HTTP Method │ Endpoint                    │ Action
────────────┼─────────────────────────────┼──────────────────
GET         │ /users/                     │ List all users
POST        │ /users/                     │ Create user
GET         │ /users/{id}                 │ Get user by id
GET         │ /users/{id}/calculations    │ Get user's calculations

GET         │ /calculations/              │ List all calculations
POST        │ /calculations/              │ Create calculation
GET         │ /calculations/{id}          │ Get calculation by id
PUT         │ /calculations/{id}          │ Update calculation
DELETE      │ /calculations/{id}          │ Delete calculation

GET         │ /                           │ Root (welcome)
GET         │ /health                     │ Health check
GET         │ /docs                       │ API documentation
```

### Request/Response Flow

```
┌──────────────────────────────────────────────────────────────┐
│                    HTTP Request/Response                      │
└──────────────────────────────────────────────────────────────┘

Client Request:
───────────────
POST /calculations/ HTTP/1.1
Content-Type: application/json

{
  "operation": "multiply",
  "operand_a": 4.0,
  "operand_b": 5.0,
  "result": 20.0,
  "user_id": 1
}

    │
    ▼
┌─────────────────┐
│  FastAPI        │  1. Validate with Pydantic schema
│  Middleware     │  2. Check types and constraints
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  SQLAlchemy     │  3. Create ORM object
│  ORM Layer      │  4. Generate SQL
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  PostgreSQL     │  5. Execute INSERT
│  Database       │  6. Return record with id
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Response       │  7. Serialize to JSON
│  Serialization  │  8. Return with 201 status
└────────┬────────┘
         │
         ▼

Server Response:
────────────────
HTTP/1.1 201 Created
Content-Type: application/json

{
  "id": 3,
  "operation": "multiply",
  "operand_a": 4.0,
  "operand_b": 4.0,
  "result": 20.0,
  "timestamp": "2025-12-08T10:30:00",
  "user_id": 1
}
```

## 🔐 Database Connection

### Connection String Anatomy

```
postgresql://username:password@host:port/database

postgresql://postgres:postgres@db:5432/fastapi_db
     │          │         │    │       │
     │          │         │    │       └─ Database name
     │          │         │    └───────── Port number
     │          │         └────────────── Hostname (Docker service)
     │          └──────────────────────── Password
     └─────────────────────────────────── Username
```

### Connection Pool

```
┌─────────────────────────────────────────────────────────┐
│              SQLAlchemy Connection Pool                  │
│                                                          │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐             │
│  │Connection│  │Connection│  │Connection│  (Pool)     │
│  │    1     │  │    2     │  │    3     │             │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘             │
│       │             │             │                     │
│       └─────────────┴─────────────┘                     │
│                     │                                   │
└─────────────────────┼───────────────────────────────────┘
                      │
                      ▼
              ┌───────────────┐
              │  PostgreSQL   │
              │   Database    │
              └───────────────┘
```

## 📦 Docker Volumes

### Data Persistence

```
┌─────────────────────────────────────────────────────────────┐
│                   Docker Host Machine                        │
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │            Docker Volumes (Persistent)                  │ │
│  │                                                          │ │
│  │  ┌──────────────────┐      ┌──────────────────┐       │ │
│  │  │ postgres_data    │      │  pgadmin_data    │       │ │
│  │  │                  │      │                  │       │ │
│  │  │ - Database files │      │ - pgAdmin config │       │ │
│  │  │ - WAL logs       │      │ - User settings  │       │ │
│  │  │ - Table data     │      │ - Connections    │       │ │
│  │  └────────▲─────────┘      └────────▲─────────┘       │ │
│  │           │                          │                  │ │
│  └───────────┼──────────────────────────┼─────────────────┘ │
│              │                          │                    │
│  ┌───────────┼──────────────────────────┼─────────────────┐ │
│  │  Docker Containers (Ephemeral)       │                 │ │
│  │                                       │                 │ │
│  │  ┌───────────────────┐    ┌─────────────────┐        │ │
│  │  │  PostgreSQL       │    │    pgAdmin       │        │ │
│  │  │  Container        │    │    Container     │        │ │
│  │  │                   │    │                  │        │ │
│  │  │ Mounts volume ────┘    └──── Mounts volume        │ │
│  │  └───────────────────┘         └─────────────────┘   │ │
│  └──────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘

Data persists even if containers are deleted!
Run `docker compose down -v` to remove volumes
```

## 🌐 Network Communication

```
┌─────────────────────────────────────────────────────────────┐
│              Docker Network: fastapi_network                 │
│              Type: bridge                                    │
│                                                              │
│  ┌─────────────┐          ┌─────────────┐                  │
│  │   FastAPI   │          │  pgAdmin    │                  │
│  │             │          │             │                  │
│  │  Connects   │          │  Connects   │                  │
│  │  to DB via  │          │  to DB via  │                  │
│  │  hostname:  │          │  hostname:  │                  │
│  │    "db"     │          │    "db"     │                  │
│  └──────┬──────┘          └──────┬──────┘                  │
│         │                        │                          │
│         └────────────┬───────────┘                          │
│                      │                                      │
│                      ▼                                      │
│              ┌───────────────┐                              │
│              │  PostgreSQL   │                              │
│              │               │                              │
│              │  Service name:│                              │
│              │     "db"      │                              │
│              └───────────────┘                              │
│                                                              │
└─────────────────────────────────────────────────────────────┘

External access via localhost:
- localhost:8000 → FastAPI
- localhost:5432 → PostgreSQL
- localhost:5050 → pgAdmin
```

## 🔄 Complete CRUD Cycle

```
┌──────────────────────────────────────────────────────────────┐
│                     CRUD Operations                           │
└──────────────────────────────────────────────────────────────┘

CREATE (Insert)
───────────────
API: POST /users/
SQL: INSERT INTO users (username, email) VALUES (...)
Result: New user with id = 1

READ (Select)
─────────────
API: GET /users/
SQL: SELECT * FROM users
Result: List of all users

API: GET /users/1
SQL: SELECT * FROM users WHERE id = 1
Result: Single user object

UPDATE (Modify)
───────────────
API: PUT /calculations/1
SQL: UPDATE calculations SET result = 6 WHERE id = 1
Result: Updated calculation record

DELETE (Remove)
───────────────
API: DELETE /calculations/2
SQL: DELETE FROM calculations WHERE id = 2
Result: Record removed, returns 200 OK
```

## 🎯 Key Concepts Summary

### One-to-Many Relationship
```
1 User ──┬──► Calculation 1
         ├──► Calculation 2
         ├──► Calculation 3
         └──► Calculation N
```

### Foreign Key Constraint
```
calculations.user_id ─────► users.id
                        Must exist!
```

### Cascade Delete
```
DELETE User ───► Automatically DELETE All User's Calculations
```

### Database Normalization
```
Instead of:
┌────────────────────────────────────────────┐
│ username │ email   │ operation │ result  │
├──────────┼─────────┼───────────┼─────────┤
│ alice    │ a@e.com │ add       │ 5       │
│ alice    │ a@e.com │ divide    │ 5       │  ❌ Redundant!
└────────────────────────────────────────────┘

Use:
┌──────────┬─────────┐   ┌───────────┬─────────┐
│ username │ email   │   │ operation │ user_id │
├──────────┼─────────┤   ├───────────┼─────────┤
│ alice    │ a@e.com │   │ add       │ 1       │
└──────────┴─────────┘   │ divide    │ 1       │
                         └───────────┴─────────┘
                              ✅ Normalized!
```

---

This architecture provides:
- ✅ Data integrity through foreign keys
- ✅ Automatic cleanup with cascade delete
- ✅ Efficient queries with joins
- ✅ RESTful API design
- ✅ Container isolation
- ✅ Data persistence
- ✅ Scalable architecture

---

**For implementation details, see:**
- [README.md](README.md) - Full documentation
- [app/models.py](app/models.py) - ORM definitions
- [docker-compose.yml](docker-compose.yml) - Service configuration
