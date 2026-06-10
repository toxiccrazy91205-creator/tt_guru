from sqlalchemy import Column, Integer, String
from sqlalchemy.orm import declarative_base

Base = declarative_base()

class User(Base):
    __tablename__ = "users"

    userid = Column(Integer, primary_key=True, index=True)
    username = Column(String(255), unique=True, index=True)
    password = Column(String(255))
    firstName = Column(String(255))
    lastName = Column(String(255))
    email = Column(String(255), unique=True, index=True)
    phone = Column(String(50))
    subscription_status = Column(Integer, default=0)
    free_by_admin = Column(Integer, default=0)
    warning = Column(Integer, default=0)
    trial_warning = Column(Integer, default=0)
