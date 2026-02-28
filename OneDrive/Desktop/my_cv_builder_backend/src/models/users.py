from sqlalchemy import Boolean, Column, DateTime, Integer, String
from ..database import Base


class User(Base):
    __tablename__ = "user"

    id = Column(Integer, primary_key=True, index=True)
    email = Column(String(255), unique=True, index=True, nullable=False)
    password = Column(String(255), nullable=False)
    is_verified = Column(Boolean, default=False)
    verification_token = Column(String, nullable=True, )
    reset_token = Column(String, nullable=True)
    reset_token_expiry = Column(DateTime, nullable=True)