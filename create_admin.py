import asyncio
from app.database import SessionLocal, engine, Base
from app.models.user import User
from app.services.security import get_password_hash

def init_db():
    Base.metadata.create_all(bind=engine)
    db = SessionLocal()
    
    # Check if admin exists
    admin = db.query(User).filter(User.username == "admin").first()
    if not admin:
        new_admin = User(
            username="admin",
            password_hash=get_password_hash("admin123"),
            role="admin",
            is_active=True
        )
        db.add(new_admin)
        db.commit()
        print("Admin user created! (username: admin, password: admin123)")
    else:
        print("Admin user already exists.")
        
    db.close()

if __name__ == "__main__":
    init_db()
