from sql_server.pyodbc.base import DatabaseWrapper as SQLServerDatabaseWrapper


class DatabaseWrapper(SQLServerDatabaseWrapper):
    _sql_server_versions = {
        **SQLServerDatabaseWrapper._sql_server_versions,
        16: 2019,
    }
