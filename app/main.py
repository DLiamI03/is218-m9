from fastapi import FastAPI, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List
from . import models, schemas, database

# Create database tables
models.Base.metadata.create_all(bind=database.engine)

app = FastAPI(title="FastAPI Calculator with PostgreSQL")


@app.get("/")
def read_root():
    """Root endpoint"""
    return {
        "message": "Welcome to FastAPI Calculator API",
        "docs": "/docs",
        "database": "PostgreSQL",
        "version": "1.0.0"
    }


@app.get("/health")
def health_check(db: Session = Depends(database.get_db)):
    """Health check endpoint"""
    try:
        # Test database connection
        db.execute("SELECT 1")
        return {"status": "healthy", "database": "connected"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Database connection failed: {str(e)}")


# User endpoints
@app.post("/users/", response_model=schemas.User)
def create_user(user: schemas.UserCreate, db: Session = Depends(database.get_db)):
    """Create a new user"""
    db_user = models.User(username=user.username, email=user.email)
    db.add(db_user)
    db.commit()
    db.refresh(db_user)
    return db_user


@app.get("/users/", response_model=List[schemas.User])
def read_users(skip: int = 0, limit: int = 100, db: Session = Depends(database.get_db)):
    """Get all users"""
    users = db.query(models.User).offset(skip).limit(limit).all()
    return users


@app.get("/users/{user_id}", response_model=schemas.User)
def read_user(user_id: int, db: Session = Depends(database.get_db)):
    """Get a specific user"""
    user = db.query(models.User).filter(models.User.id == user_id).first()
    if user is None:
        raise HTTPException(status_code=404, detail="User not found")
    return user


# Calculation endpoints
@app.post("/calculations/", response_model=schemas.Calculation)
def create_calculation(calc: schemas.CalculationCreate, db: Session = Depends(database.get_db)):
    """Create a new calculation"""
    db_calc = models.Calculation(**calc.dict())
    db.add(db_calc)
    db.commit()
    db.refresh(db_calc)
    return db_calc


@app.get("/calculations/", response_model=List[schemas.Calculation])
def read_calculations(skip: int = 0, limit: int = 100, db: Session = Depends(database.get_db)):
    """Get all calculations"""
    calculations = db.query(models.Calculation).offset(skip).limit(limit).all()
    return calculations


@app.get("/calculations/{calc_id}", response_model=schemas.Calculation)
def read_calculation(calc_id: int, db: Session = Depends(database.get_db)):
    """Get a specific calculation"""
    calc = db.query(models.Calculation).filter(models.Calculation.id == calc_id).first()
    if calc is None:
        raise HTTPException(status_code=404, detail="Calculation not found")
    return calc


@app.put("/calculations/{calc_id}", response_model=schemas.Calculation)
def update_calculation(calc_id: int, calc: schemas.CalculationUpdate, db: Session = Depends(database.get_db)):
    """Update a calculation"""
    db_calc = db.query(models.Calculation).filter(models.Calculation.id == calc_id).first()
    if db_calc is None:
        raise HTTPException(status_code=404, detail="Calculation not found")
    
    for key, value in calc.dict(exclude_unset=True).items():
        setattr(db_calc, key, value)
    
    db.commit()
    db.refresh(db_calc)
    return db_calc


@app.delete("/calculations/{calc_id}")
def delete_calculation(calc_id: int, db: Session = Depends(database.get_db)):
    """Delete a calculation"""
    db_calc = db.query(models.Calculation).filter(models.Calculation.id == calc_id).first()
    if db_calc is None:
        raise HTTPException(status_code=404, detail="Calculation not found")
    
    db.delete(db_calc)
    db.commit()
    return {"message": "Calculation deleted successfully"}


@app.get("/users/{user_id}/calculations", response_model=List[schemas.Calculation])
def read_user_calculations(user_id: int, db: Session = Depends(database.get_db)):
    """Get all calculations for a specific user"""
    calculations = db.query(models.Calculation).filter(models.Calculation.user_id == user_id).all()
    return calculations
