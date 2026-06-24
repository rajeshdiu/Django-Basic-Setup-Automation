# Django Basic Setup Automation

A PowerShell-based automation script that quickly scaffolds a Django project with Django REST Framework (DRF), static file support, templates, and a basic homepage.

## Features

* Creates a Python virtual environment
* Installs Django and Django REST Framework
* Creates a Django project and app
* Configures templates and static files
* Generates a basic homepage
* Sets up URL routing
* Runs database migrations
* Creates a ready-to-run project structure

## Project Structure

After running the setup script, your project will look similar to:

```text
ProjectFolder/
│
├── env/
│
├── manage.py
│
├── myProject/
│   ├── __init__.py
│   ├── settings.py
│   ├── urls.py
│   ├── asgi.py
│   └── wsgi.py
│
├── myApp/
│   ├── migrations/
│   ├── templates/
│   │   └── myApp/
│   │       └── index.html
│   ├── views.py
│   ├── models.py
│   └── admin.py
│
├── static/
│   ├── css/
│   │   └── style.css
│   ├── js/
│   └── images/
│
├── requirements.txt
└── README.md
```

## Requirements

* Python 3.8+
* pip
* Windows PowerShell

Verify installation:

```bash
python --version
pip --version
```

## Installation

Clone the repository:

```bash
git clone <repository-url>
cd Django-Basic-Setup-Automation
```

## Running the Setup Script

### Step 1: Open PowerShell

Navigate to the project directory:

```powershell
cd path\to\Django-Basic-Setup-Automation
```

### Step 2: Allow Script Execution

If you receive:

```text
running scripts is disabled on this system
```

Run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### Step 3: Execute the Script

```powershell
.\SETUP.ps1
```

The script will automatically:

1. Create a virtual environment
2. Install dependencies
3. Create the Django project
4. Create the Django app
5. Configure settings
6. Create templates
7. Create static directories
8. Run migrations

## Manual Commands

If you prefer doing everything manually:

### Create Virtual Environment

```bash
python -m venv env
```

### Activate Environment

Windows:

```powershell
env\Scripts\Activate.ps1
```

### Install Packages

```bash
pip install django djangorestframework
```

### Create Project

```bash
django-admin startproject myProject .
```

### Create App

```bash
python manage.py startapp myApp
```

### Run Migrations

```bash
python manage.py migrate
```

### Start Development Server

```bash
python manage.py runserver
```

Visit:

```text
http://127.0.0.1:8000/
```

## Default Homepage

The generated homepage includes:

* Welcome message
* Basic styling
* Static CSS support
* Template rendering

Example:

```html
<h2>Welcome to myProject</h2>
<p>This is your basic Django setup!</p>
```

## Static Files

Static files are stored in:

```text
static/
├── css/
├── js/
└── images/
```

Example CSS:

```css
body {
    font-family: Arial, sans-serif;
    background: #0879eb;
}

.container {
    width: 500px;
    margin: 80px auto;
    background: white;
    padding: 20px;
    border-radius: 6px;
}
```

## Django Admin

Create a superuser:

```bash
python manage.py createsuperuser
```

Access the admin panel:

```text
http://127.0.0.1:8000/admin/
```

## Django REST Framework

The setup includes Django REST Framework.

Add it to `INSTALLED_APPS`:

```python
INSTALLED_APPS = [
    ...
    'rest_framework',
]
```

Example API View:

```python
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['GET'])
def api_home(request):
    return Response({
        "message": "Hello from DRF"
    })
```

## Common Issues

### PowerShell Execution Policy Error

Error:

```text
running scripts is disabled on this system
```

Fix:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### Python Not Found

Error:

```text
python is not recognized
```

Fix:

* Reinstall Python
* Enable "Add Python to PATH"

Verify:

```bash
python --version
```

### Virtual Environment Activation Error

Run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Then:

```powershell
env\Scripts\Activate.ps1
```

### Django Not Found

Install dependencies:

```bash
pip install django djangorestframework
```

## Future Improvements

* User authentication
* Custom models
* CRUD APIs
* JWT authentication
* PostgreSQL integration
* Docker support
* CI/CD pipelines
* Production deployment configuration

## Contributing

Contributions are welcome.

1. Fork the repository
2. Create a feature branch

```bash
git checkout -b feature/new-feature
```

3. Commit changes

```bash
git commit -m "Add new feature"
```

4. Push branch

```bash
git push origin feature/new-feature
```

5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Author

Developed for rapid Django project setup and learning purposes.

Happy Coding!
