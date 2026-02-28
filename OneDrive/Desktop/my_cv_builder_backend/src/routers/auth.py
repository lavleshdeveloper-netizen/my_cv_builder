from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from datetime import datetime, timedelta, timezone
from ..utils.token import create_reset_token
from ..utils.email import send_reset_email
from ..schemas.user import UserCreate, UserOut, LoginRequest,ForgotPasswordRequest,ResetPasswordRequest
from ..utils.token import create_access_token
from ..dependencies.security import verify_password
from ..database import get_db
from ..models.users import User     
from ..dependencies.security import get_password_hash
from ..utils.email import send_verification_email
from ..utils.token import create_verification_token


router = APIRouter(prefix="/auth", tags=["auth"])

from fastapi import BackgroundTasks

@router.post("/signup", response_model=UserOut, status_code=201)
async def signup(
    user_in: UserCreate,
    background_tasks: BackgroundTasks,
    db: Session = Depends(get_db)
):
    existing = db.query(User).filter(User.email == user_in.email).first()
    print(db.bind.url)

    if existing:
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="Email already registered"
        )
    hashed_password = get_password_hash(user_in.password)
    verification_token = create_verification_token()

    new_user = User(
        email=user_in.email,
        password=hashed_password,
        verification_token=verification_token,
    )

    db.add(new_user)
    db.commit()
    db.refresh(new_user)

    # ✅ Correct way
    background_tasks.add_task(
        send_verification_email,
        user_in.email,
        verification_token
    )
    
    return new_user



@router.get("/verify/{token}")
async def verify_email(token: str, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.verification_token == token).first()

    if not user:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Invalid or expired verification token"
        )

    user.is_verified = True
    user.verification_token = None

    db.commit()

    return {"message": "Email successfully verified"}


@router.post("/login")
async def login(
    data: LoginRequest,
    db: Session = Depends(get_db)
):
    user = db.query(User).filter(User.email == data.email).first()

    if not user or not verify_password(data.password, user.password):
        raise HTTPException(status_code=400, detail="Invalid credentials")

    if not user.is_verified:
        raise HTTPException(status_code=403, detail="Email not verified")

    access_token = create_access_token({"sub": user.email})

    return {
        "access_token": access_token,
        "token_type": "bearer"
    }


@router.post("/forgot-password")
async def forgot_password(
    data: ForgotPasswordRequest,
    background_tasks: BackgroundTasks,
    db: Session = Depends(get_db)
):
    user = db.query(User).filter(User.email == data.email).first()

    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    token = create_reset_token()
    user.reset_token = token
    user.reset_token_expiry = datetime.utcnow() + timedelta(minutes=15)

    db.commit()

    background_tasks.add_task(send_reset_email, data.email, token)

    return {"message": "Password reset link sent"}

from datetime import datetime

@router.post("/reset-password/{token}")
async def reset_password(
    token: str,
    data: ResetPasswordRequest,
    db: Session = Depends(get_db)
):
    user = db.query(User).filter(User.reset_token == token).first()

    if not user:
        raise HTTPException(status_code=400, detail="Invalid token")

    if not user.reset_token_expiry:
        raise HTTPException(status_code=400, detail="Invalid token")

    # ✅ FIXED HERE
    if user.reset_token_expiry < datetime.utcnow():
        raise HTTPException(status_code=400, detail="Token expired")

    user.password = get_password_hash(data.new_password)
    user.reset_token = None
    user.reset_token_expiry = None

    db.commit()

    return {"message": "Password reset successful"}