import os


class env:
    DB_ENGINE = os.getenv('DB_ENGINE', 'sql_server.pyodbc')
    DB_NAME = os.getenv('DB_NAME', 'DERMA_9')
    DB_NAME_2 = os.getenv('DB_NAME_2', '')

    DB_HOST = os.getenv('DB_HOST', '127.0.0.1')
    PASSWORD = os.getenv('DB_PASSWORD', '')

    PORT = os.getenv('DB_PORT', '1433')
    USER = os.getenv('DB_USER', 'sa')

    JDBC_MODE = os.getenv('JDBC_MODE', 'LINUX')
    OPTIONS = {
        'driver': os.getenv('ODBC_DRIVER', 'ODBC Driver 17 for SQL Server'),
        'TrustServerCertificate': True,
    }
