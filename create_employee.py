import asyncio
from datetime import date
from app.database import SessionLocal, engine, Base
from app.models.user import User
from app.models.employee import Employee
from app.services.security import get_password_hash

def seed_employee():
    db = SessionLocal()
    
    # Check if employee user exists
    emp_user = db.query(User).filter(User.username == "karyawan1").first()
    if not emp_user:
        new_user = User(
            username="karyawan1",
            password_hash=get_password_hash("karyawan123"),
            role="employee",
            is_active=True
        )
        db.add(new_user)
        db.commit()
        db.refresh(new_user)
        
        # Create employee profile
        new_employee = Employee(
            user_id=new_user.id,
            nik="EMP001",
            nama="Budi Santoso",
            jabatan="Staff IT",
            tanggal_masuk=date(2023, 1, 1),
            tanggal_berakhir_kontrak=date(2026, 12, 31),
            status_aktif=True
        )
        db.add(new_employee)
        db.commit()
        
        print("Akun Karyawan berhasil dibuat! (Username: karyawan1, Password: karyawan123)")
    else:
        print("Akun Karyawan sudah ada.")
        
    db.close()

if __name__ == "__main__":
    seed_employee()
