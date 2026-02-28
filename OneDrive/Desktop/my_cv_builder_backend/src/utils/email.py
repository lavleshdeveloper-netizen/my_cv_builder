import aiosmtplib
from email.message import EmailMessage

from ..config import settings

async def send_verification_email(email: str, token: str):
    verification_url = f"{settings.backend_url}/api/auth/verify/{token}"
    message = EmailMessage()
    message["From"] = settings.mail_from
    message["To"] = email
    message["Subject"] = "Verify Your Email Address"
    message.set_content(
        f"Please verify your email by clicking:\n{verification_url}\n\n"
        "This link expires soon."
    )

    try:
        await aiosmtplib.send(
            message,
            hostname=settings.mail_server,
            port=587,
            username=settings.mail_username,
            password=settings.mail_password,
            start_tls=True,  # ✅ correct for Gmail
        )
    except Exception as e:
        print(f"Email failed: {e}")


async def send_reset_email(email: str, token: str):
    reset_url = f"{settings.backend_url}/api/auth/reset-password/{token}"

    message = EmailMessage()
    message["From"] = settings.mail_from
    message["To"] = email
    message["Subject"] = "Reset Your Password"
    message.set_content(
        f"Click the link below to reset your password:\n{reset_url}"
    )

    await aiosmtplib.send(
        message,
        hostname=settings.mail_server,
        port=587,
        username=settings.mail_username,
        password=settings.mail_password,
        start_tls=True,
    )