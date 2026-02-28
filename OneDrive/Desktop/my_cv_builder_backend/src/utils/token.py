from datetime import datetime, timedelta, timezone

import jwt

from ..config import settings


def create_verification_token() -> str:
    import secrets
    return secrets.token_urlsafe(32)


def create_access_token(data: dict) -> str:
    to_encode = data.copy()
    expire = datetime.now(timezone.utc) + timedelta(hours=settings.access_token_expire_hours)
    to_encode.update({"exp": expire})
    encoded_jwt = jwt.encode(to_encode, settings.secret_key, algorithm=settings.algorithm)
    return encoded_jwt


def create_reset_token():
    import secrets
    return secrets.token_urlsafe(32)