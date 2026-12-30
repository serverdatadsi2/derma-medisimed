# SIMKLINIK IMMODERMA

## REQUIREMENTS
- [Download Python 3.9.2](https://www.python.org/ftp/python/3.9.2/python-3.9.2-amd64.exe)
- [Download JAVA](https://download.java.net/java/GA/jdk16/7863447f0ab643c585b9bdebf67c69db/36/GPL/openjdk-16_windows-x64_bin.zip)

## VIRTUAL ENVIRONMENT
### - Create
`python -m venv virtualenv`

### - Activate
`virtualenv\Scripts\activate`

### - Install Requirements
`pip install django==2.2.19 pyodbc==4.0.30 django-mssql-backend-azure==2.9.2 python-dateutil simplejson pyreportjasper==1.0.2 requests pyOpenSSL pycryptodome cryptography pusher openpyxl python-dotenv bcrypt lzstring`

## CONFIGURASI DATABASE

Salin `.env.example` menjadi `.env`, kemudian isi `DJANGO_SECRET_KEY` dan parameter SQL Server. File `.env` tidak boleh di-commit.

Pada Windows, `DB_USER` dan `DB_PASSWORD` boleh kosong untuk Windows Authentication. Pastikan login Windows Anda memiliki akses `db_owner` pada database `derma9` dan ODBC Driver 17/18 sudah terpasang.

Pada Ubuntu, gunakan SQL login (`DB_USER`, `DB_PASSWORD`) dan host/port TCP SQL Server.

## UBUNTU

Jalankan aplikasi pada port 8002 dengan perintah berikut.

`bash run_8002.sh`
"# derma-medisimed" 
"# derma-medisimed" 
