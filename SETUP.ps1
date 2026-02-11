param (
    [string]$RootFolder = "ProjectFolder",
    [string]$ProjectName = "myProject",
    [string]$AppName = "myApp"
)

# -----------------------------
# Step 1: Create root folder
# -----------------------------
Write-Host "Creating root folder..." -ForegroundColor Cyan
mkdir $RootFolder -ErrorAction SilentlyContinue
Set-Location $RootFolder

# -----------------------------
# Step 2: Create virtual environment
# -----------------------------
Write-Host "Creating virtual environment..." -ForegroundColor Cyan
python -m venv env

# -----------------------------
# Step 3: Activate virtual environment
# -----------------------------
Write-Host "Activating virtual environment..." -ForegroundColor Cyan
& "$PWD\env\Scripts\Activate.ps1"

# -----------------------------
# Step 4: Install Django & DRF
# -----------------------------
Write-Host "Installing Django & DRF..." -ForegroundColor Cyan
pip install django djangorestframework

# -----------------------------
# Step 5: Create Django project in outer folder
# -----------------------------
Write-Host "Creating Django project..." -ForegroundColor Cyan
django-admin startproject $ProjectName .

# -----------------------------
# Step 6: Adjust folder structure & create app
# -----------------------------
Write-Host "Creating app and static folder..." -ForegroundColor Cyan
mkdir static
python manage.py startapp $AppName

# -----------------------------
# Step 7: Create templates and static subfolders
# -----------------------------
Write-Host "Creating templates and static folders..." -ForegroundColor Cyan
"static\css","static\js","static\images","$AppName\templates\$AppName" | ForEach-Object { mkdir $_ }

# -----------------------------
# Step 8: Create a simple template
# -----------------------------
@"
{% load static %}
<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
    <link rel='stylesheet' href='{% static "css/style.css" %}'>
</head>
<body>
<div class='container'>
    <h2>Welcome to $ProjectName</h2>
    <p>This is your basic Django setup!</p>
</div>
</body>
</html>
"@ | Set-Content "$AppName\templates\$AppName\index.html"

# -----------------------------
# Step 9: Create simple CSS
# -----------------------------
@"
body { font-family: Arial, sans-serif; background:#0879eb; }
.container { width:500px; margin:80px auto; background:white; padding:20px; border-radius:6px; box-shadow:0 0 15px rgba(0,0,0,.1); text-align:center; }
"@ | Set-Content "static\css\style.css"

# -----------------------------
# Step 10: Update settings.py
# -----------------------------
Write-Host "Updating settings.py..." -ForegroundColor Cyan
$settingsPath = "$ProjectName\settings.py"

# Add app to INSTALLED_APPS
(Get-Content $settingsPath) -replace "INSTALLED_APPS = \[", "INSTALLED_APPS = [`n    '$AppName'," | Set-Content $settingsPath

# Add templates DIRS
$settingsContent = Get-Content $settingsPath
if ($settingsContent -notmatch "DIRS") {
    (Get-Content $settingsPath) -replace "'DIRS': \[\]", "'DIRS': [BASE_DIR / '$AppName' / 'templates']" | Set-Content $settingsPath
}

# Add STATICFILES_DIRS
$settingsContent = Get-Content $settingsPath
if ($settingsContent -notmatch "STATICFILES_DIRS") {
    Add-Content $settingsPath "`nSTATICFILES_DIRS = [ BASE_DIR / 'static' ]"
}

# -----------------------------
# Step 11: Update urls.py
# -----------------------------
Write-Host "Updating urls.py..." -ForegroundColor Cyan
$urlsPath = "$ProjectName\urls.py"

@"
from django.contrib import admin
from django.urls import path
from django.conf import settings
from django.conf.urls.static import static
from $AppName.views import home

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', home),
]

# Serve static files during development
if settings.DEBUG:
    urlpatterns += static(settings.STATIC_URL, document_root=settings.STATICFILES_DIRS[0])
"@ | Set-Content $urlsPath

# -----------------------------
# Step 12: Create basic view
# -----------------------------
Write-Host "Creating basic view..." -ForegroundColor Cyan
@"
from django.shortcuts import render

def home(request):
    return render(request, '$AppName/index.html')
"@ | Set-Content "$AppName\views.py"

# -----------------------------
# Step 13: Initial migrate
# -----------------------------
Write-Host "Running migrations..." -ForegroundColor Cyan
python manage.py migrate

# -----------------------------
# Step 14: Create .gitignore
# -----------------------------
@"
env/
__pycache__/
*.pyc
db.sqlite3
.env
"@ | Set-Content .gitignore

# -----------------------------
# Step 15: Save requirements
# -----------------------------
pip freeze > requirements.txt

# -----------------------------
# Step 16: Create superuser
# -----------------------------
Write-Host "Creating Django superuser..." -ForegroundColor Cyan

$superuserScript = @"
import os
import django
from django.contrib.auth import get_user_model

os.environ.setdefault('DJANGO_SETTINGS_MODULE', '$ProjectName.settings')
django.setup()

User = get_user_model()

if not User.objects.filter(username='admin').exists():
    User.objects.create_superuser('admin', 'admin@example.com', '1234')
    print('Superuser created: username=admin, password=1234')
else:
    print('Superuser already exists')
"@

$superuserScript | Set-Content "create_superuser.py"
python create_superuser.py
Remove-Item "create_superuser.py"

# -----------------------------
# Step 17: Run server
# -----------------------------
Write-Host "`n[DONE] Basic Django project setup complete!" -ForegroundColor Green
Start-Process "http://127.0.0.1:8000/"
python manage.py runserver
