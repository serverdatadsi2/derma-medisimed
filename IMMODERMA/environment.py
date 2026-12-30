import os
from pathlib import Path

from dotenv import load_dotenv

load_dotenv(Path(__file__).resolve().parent.parent / ".env")

class env:
    DJANGO_SECRET_KEY = os.getenv("DJANGO_SECRET_KEY", "")
    DB_ENGINE = os.getenv("DB_ENGINE", "IMMODERMA.db_backends.sql_server_2022")
    DB_NAME = os.getenv('DB_NAME', 'derma9')
    DB_NAME_2 = os.getenv('DB_NAME_2', '')
    DB_HOST = os.getenv(
        "DB_HOST", r"localhost\SQLEXPRESS" if os.name == "nt" else "localhost"
    )
    PORT = os.getenv("DB_PORT", "" if "\\" in DB_HOST else "1433")
    USER = os.getenv("DB_USER", "")
    PASSWORD = os.getenv("DB_PASSWORD", "")
    OPTIONS = {
        "driver": os.getenv(
            "DB_DRIVER",
            os.getenv("ODBC_DRIVER"),
        ) or (
            "ODBC Driver 17 for SQL Server"
            if os.name == "nt"
            else "ODBC Driver 18 for SQL Server",
        ),
        # SQL Server Express installations commonly use a self-signed
        # certificate.  Trust it by default for the local development
        # connection; production deployments can override this in .env.
        "extra_params": os.getenv(
            "DB_EXTRA_PARAMS", "TrustServerCertificate=yes;Encrypt=no"
        ),
    }
    JDBC_URL = os.getenv("JDBC_URL")
    JDBC_DRIVER = os.getenv(
        "JDBC_DRIVER", "com.microsoft.sqlserver.jdbc.SQLServerDriver"
    )
    JDBC_MODE = os.getenv("JDBC_MODE", "WINDOWS" if os.name == "nt" else "LINUX")
    DEBUG = os.getenv("DJANGO_DEBUG", "1") == "1"
    ALLOWED_HOSTS = os.getenv(
        "DJANGO_ALLOWED_HOSTS", "localhost,127.0.0.1,[::1]"
    ).split(",")
    ALLOWED_HOSTS = [host.strip() for host in ALLOWED_HOSTS if host.strip()]

    SATU_SEHAT_URL = "https://api-satusehat.kemkes.go.id/oauth2/v1"
    SATU_SEHAT_URL_DATA = "https://api-satusehat.kemkes.go.id/fhir-r4/v1"
