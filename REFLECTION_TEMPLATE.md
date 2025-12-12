# Assignment Reflection - FastAPI with PostgreSQL

**Student Name**: [Your Name]  
**Course**: IS218  
**Date**: December 8, 2025  
**Assignment**: Docker Compose Setup with FastAPI, PostgreSQL, and pgAdmin

---

## 1. Setup Experience

### Initial Setup
**Describe your experience setting up the Docker environment:**

- What was straightforward?
- Did you encounter any issues when running `docker-compose up --build`?
- How long did it take for all services to start?

[Write your response here - 2-3 paragraphs]

---

### pgAdmin Configuration
**Describe connecting to PostgreSQL through pgAdmin:**

- Was the server registration process clear?
- Did you remember to use `db` as the hostname instead of `localhost`?
- What was your experience with the Query Tool interface?

[Write your response here - 2-3 paragraphs]

---

## 2. Challenges Encountered

### Technical Challenges
**List any technical difficulties you faced:**

1. **Challenge #1**: [Describe the issue]
   - **Solution**: [How you resolved it]

2. **Challenge #2**: [Describe the issue]
   - **Solution**: [How you resolved it]

3. **Challenge #3**: [Describe the issue]
   - **Solution**: [How you resolved it]

[Add more as needed]

---

### Conceptual Challenges
**Were there any concepts that were difficult to understand?**

- Docker containers and services
- Database relationships and foreign keys
- SQL syntax and operations
- FastAPI framework

[Write your response here - 2-3 paragraphs]

---

## 3. Understanding Database Relationships

### One-to-Many Relationship
**Explain the relationship between users and calculations tables:**

- What is a foreign key and how is it used in this project?
- Why is `user_id` in the calculations table?
- What happens when you delete a user who has calculations?

[Write your response here - 2-3 paragraphs]

---

### Foreign Key Constraints
**Explain the purpose of `ON DELETE CASCADE`:**

- What would happen if you tried to insert a calculation with a non-existent user_id?
- How does this constraint maintain data integrity?
- Can you think of a real-world example where this would be useful?

[Write your response here - 1-2 paragraphs]

---

## 4. SQL Operations Understanding

### CREATE Tables
**What did you learn from creating the tables?**

- Why do we need to define data types (VARCHAR, INTEGER, FLOAT)?
- What is the purpose of SERIAL PRIMARY KEY?
- Why are some fields marked as NOT NULL?

[Write your response here - 1-2 paragraphs]

---

### INSERT Operations
**Observations about inserting data:**

- Why must we insert users before calculations?
- What would happen if you tried to insert a calculation with user_id = 99?

[Write your response here - 1-2 paragraphs]

---

### SELECT Queries and JOINs
**Understanding data retrieval:**

- Explain what the JOIN query does
- Why is joining tables useful?
- How does it differ from running two separate SELECT queries?

[Write your response here - 2-3 paragraphs]

---

### UPDATE Operations
**Experience with updating records:**

- Why is it important to use a WHERE clause?
- What would happen if you omitted the WHERE clause in an UPDATE?

[Write your response here - 1 paragraph]

---

### DELETE Operations
**Understanding deletions:**

- How did the CASCADE delete work when you deleted a user?
- What are the risks of DELETE operations?
- Why should you always use WHERE clauses with DELETE?

[Write your response here - 1-2 paragraphs]

---

## 5. FastAPI Integration

### API Endpoints
**How does FastAPI interact with the database?**

- What is the role of SQLAlchemy in this project?
- How do the API endpoints relate to the SQL operations you performed?
- Did you test any of the API endpoints in the Swagger docs?

[Write your response here - 2-3 paragraphs]

---

## 6. Key Learnings

### Most Important Concepts
**What are the top 3 things you learned from this assignment?**

1. [Learning #1]
2. [Learning #2]
3. [Learning #3]

[Elaborate on each - 1 paragraph each]

---

### Practical Applications
**How might you use these skills in future projects?**

- Web application development
- Database design
- API development
- DevOps and containerization

[Write your response here - 2-3 paragraphs]

---

## 7. Docker Compose Benefits

### Container Orchestration
**What advantages does Docker Compose provide?**

- How does it simplify running multiple services?
- What would it be like to set up PostgreSQL and pgAdmin manually?
- How does this help with team collaboration?

[Write your response here - 2-3 paragraphs]

---

### Environment Consistency
**Why is containerization important for development?**

- "It works on my machine" problem
- Reproducibility across different systems
- Isolation from host system

[Write your response here - 1-2 paragraphs]

---

## 8. Areas for Further Exploration

### What would you like to learn more about?

- [ ] Advanced SQL queries (aggregations, subqueries)
- [ ] Database indexing and performance optimization
- [ ] More complex FastAPI features (authentication, middleware)
- [ ] Database migrations with Alembic
- [ ] Testing strategies for APIs and databases
- [ ] Docker production deployment
- [ ] Other: [Specify]

[Explain why these interest you - 1-2 paragraphs]

---

## 9. Time Investment

**Approximately how long did each section take?**

- Docker setup and configuration: ___ minutes
- Creating SQL scripts: ___ minutes
- Executing queries in pgAdmin: ___ minutes
- Testing and troubleshooting: ___ minutes
- Taking screenshots: ___ minutes
- Creating documentation: ___ minutes
- Writing this reflection: ___ minutes

**Total Time**: ___ hours

---

## 10. Overall Assessment

### What went well?
[Write your response here - 1-2 paragraphs]

### What could be improved?
[Write your response here - 1-2 paragraphs]

### Final Thoughts
[Write your response here - 1-2 paragraphs]

---

## 11. References and Resources Used

**List any resources that helped you complete this assignment:**

1. [Resource name and URL]
2. [Resource name and URL]
3. [Resource name and URL]

---

**Reflection completed on**: [Date]  
**Total word count**: [Approximate count]

---

## Instructor Use Only

**Grade**: _____/100  
**Comments**:

---
