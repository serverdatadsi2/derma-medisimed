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

## UBUNTU

Salin `IMMODERMA/environment.ex.py` menjadi `IMMODERMA/environment.py`, lalu isi `DB_HOST`, `DB_USER`, `DB_PASSWORD`, dan `DB_NAME` bila diperlukan. Database default adalah `DERMA_9`.

Jalankan aplikasi pada port 8002 dengan perintah berikut.

`bash run_8002.sh`
"# derma-medisimed" 
"# derma-medisimed" 
