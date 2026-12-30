import os
from .environment import env
from datetime import datetime

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SECRET_KEY = os.getenv('DJANGO_SECRET_KEY') or getattr(env, 'DJANGO_SECRET_KEY', '')
if not SECRET_KEY:
    raise RuntimeError('Set DJANGO_SECRET_KEY in the .env file')
DEBUG = env.DEBUG
ALLOWED_HOSTS = env.ALLOWED_HOSTS

# Safe defaults for production.  Local HTTP development remains usable while
# `DJANGO_DEBUG=1`; setting it to 0 enables the HTTPS-only cookie and redirect
# controls below.
SECURE_CONTENT_TYPE_NOSNIFF = True
SECURE_BROWSER_XSS_FILTER = True
X_FRAME_OPTIONS = 'DENY'
if not DEBUG:
    SECURE_SSL_REDIRECT = True
    SESSION_COOKIE_SECURE = True
    CSRF_COOKIE_SECURE = True
    SECURE_HSTS_SECONDS = int(os.getenv('SECURE_HSTS_SECONDS', '31536000'))
    SECURE_HSTS_INCLUDE_SUBDOMAINS = True
    SECURE_HSTS_PRELOAD = True

INSTALLED_APPS = [
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',
]

MIDDLEWARE = [
    'django.middleware.security.SecurityMiddleware',
    'django.contrib.sessions.middleware.SessionMiddleware',
    'django.middleware.common.CommonMiddleware',
    'django.middleware.csrf.CsrfViewMiddleware',
    'django.contrib.auth.middleware.AuthenticationMiddleware',
    'django.contrib.messages.middleware.MessageMiddleware',
    'django.middleware.clickjacking.XFrameOptionsMiddleware',
]

ROOT_URLCONF = 'IMMODERMA.urls'

TEMPLATES = [
    {
        'BACKEND': 'django.template.backends.django.DjangoTemplates',
        'DIRS': [(os.path.join(BASE_DIR, 'templates'))],
        'APP_DIRS': True,
        'OPTIONS': {
            'context_processors': [
                'django.template.context_processors.debug',
                'django.template.context_processors.request',
                'django.contrib.auth.context_processors.auth',
                'django.contrib.messages.context_processors.messages',
            ],
        },
    },
]

WSGI_APPLICATION = 'IMMODERMA.wsgi.application'

DATABASES = {
    'default': {
        'ENGINE': env.DB_ENGINE,
        'NAME': getattr(env, 'DB_NAME', ''),
        'HOST': getattr(env, 'DB_HOST', ''),
        'PORT': getattr( env,'PORT', '1433'),
        'USER': getattr(env, 'USER', ''),
        'PASSWORD': getattr(env, 'PASSWORD', ''),
        'OPTIONS': getattr(env, 'OPTIONS' , {'driver': 'ODBC Driver 17 for SQL Server'}),
    }
}

if getattr(env, 'DB_NAME_2', ''):
    DATABASES['antrian'] = {
        'ENGINE': env.DB_ENGINE,
        'NAME': env.DB_NAME_2,
        'HOST': env.DB_HOST,
        'PORT': env.PORT,
        'USER': env.USER,
        'PASSWORD': env.PASSWORD,
        'OPTIONS': env.OPTIONS.copy(),
    }

AUTH_PASSWORD_VALIDATORS = [
    {
        'NAME': 'django.contrib.auth.password_validation.UserAttributeSimilarityValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.MinimumLengthValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.CommonPasswordValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.NumericPasswordValidator',
    },
]

LANGUAGE_CODE = 'en-us'

TIME_ZONE = 'UTC'

USE_I18N = True

USE_L10N = True

USE_TZ = True

STATIC_URL = '/static/'

SESSION_ENGINE = 'django.contrib.sessions.backends.file'
# Keep this application's sessions separate from another Django instance that
# may be running on the same host (for example the legacy app on port 8000).
# Cookies are shared between ports, so a unique name prevents cross-app
# logouts and stale/corrupt session files from being reused.
SESSION_COOKIE_NAME = os.getenv('SESSION_COOKIE_NAME', 'DERMA9_SESSION_ID')
SESSION_FILE_PATH = os.path.join(BASE_DIR, '.sessions')
os.makedirs(SESSION_FILE_PATH, exist_ok=True)
SESSION_COOKIE_HTTPONLY = True
SESSION_COOKIE_SAMESITE = 'Lax'

STATICFILES_DIRS = (
    os.path.join(BASE_DIR, 'static'),
)

STATIC_ROOT = os.path.join(BASE_DIR, 'staticfiles')

LOGGING = {
    'version': 1,
    'disable_existing_loggers': False,
    'handlers': {
        'file': {
            'level': 'DEBUG',
            'class': 'logging.FileHandler',
            'filename': os.path.join(
                BASE_DIR,
                'DEBUG',
                datetime.today().strftime('%Y-%m-%d-%H-%M-%S') + '.log',
            ),
        },
    },
    'loggers': {
        'django': {
            'handlers': ['file'],
            'level': 'DEBUG',
            'propagate': False,
        },
    },
}
UPLOAD_PATH = os.path.join(BASE_DIR, 'static', 'excel', 'uploads')

DATA_UPLOAD_MAX_MEMORY_SIZE = 10242880
