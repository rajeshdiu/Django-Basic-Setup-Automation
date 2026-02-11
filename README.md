# Getting Started with Django: Building a Basic Web App with Django REST Framework

Hey there, fellow developers! If you're diving into web development with Python, Django is one of the best frameworks out there. It's powerful, scalable, and comes with a ton of built-in features that make building web applications a breeze. In this blog post, I'll walk you through setting up a basic Django project integrated with Django REST Framework (DRF). We'll create a simple web app with a home page, static files, and even touch on API capabilities. By the end, you'll have a fully functional project ready for further development.

I'll use a real example project called "myProject" to demonstrate each step. This setup is perfect for beginners or anyone looking to quickly scaffold a Django app for prototyping or learning.

## Why Django and Django REST Framework?

Before we jump in, let's talk about why this combo is awesome. Django is a high-level Python web framework that encourages rapid development and clean, pragmatic design. It handles a lot of the heavy lifting, like database management, URL routing, and security, so you can focus on building your app's logic.

Django REST Framework (DRF) builds on top of Django to make creating APIs super easy. Whether you're building a mobile app backend or integrating with frontend frameworks like React, DRF provides tools for serialization, authentication, and more. In our project, we'll install DRF right from the start, even though we're keeping things simple with a basic web page for now.

Our project will include:
- A clean home page with some basic styling.
- Static file management for CSS, JS, and images.
- Django's admin interface for easy content management.
- A SQLite database for simplicity.
- Virtual environment setup for dependency isolation.

## Prerequisites

To follow along, you'll need:
- Python 3.8 or higher (Django 6.0.2 requires this).
- pip for installing packages.
- A code editor like VS Code.

Got that? Great! Let's get started.

## Step 1: Setting Up Your Project Environment

First things first: organization is key. We'll create a root folder for our project and set up a virtual environment to keep our dependencies isolated.

1. **Create the Root Folder**:
   Open your terminal and navigate to your desired location (like Desktop). Run:
   ```
   mkdir ProjectFolder
   cd ProjectFolder
   ```

2. **Create a Virtual Environment**:
   Virtual environments prevent package conflicts. Run:
   ```
   python -m venv env
   ```

3. **Activate the Virtual Environment**:
   - On Windows: `env\Scripts\Activate.ps1`
   - On macOS/Linux: `source env/bin/activate`

   You'll see `(env)` in your terminal prompt, indicating it's active.

## Step 2: Installing Django and DRF

With the environment ready, let's install the core packages.

Run this command:
```
pip install django djangorestframework
```

This installs Django 6.0.2 and DRF 3.16.1 (or the latest compatible versions). Easy, right?

## Step 3: Creating the Django Project

Now, we'll generate the Django project structure.

Run:
```
django-admin startproject myProject .
```

Note the dot at the end—this creates the project in the current directory instead of a subfolder. This gives us a flat structure that's easier for small projects.

## Step 4: Creating a Django App

Django projects are made up of apps—modular components. Let's create one called "myApp".

Run:
```
python manage.py startapp myApp
```

We'll also create folders for static files and templates:
```
mkdir static
mkdir static\css static\js static\images
mkdir myApp\templates\myApp
```

## Step 5: Building the Basic Views and Templates

Let's add some content. First, create a simple HTML template for the home page.

In `myApp\templates\myApp\index.html`:
```html
{% load static %}
<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
    <link rel='stylesheet' href='{% static "css/style.css" %}'>
</head>
<body>
<div class='container'>
    <h2>Welcome to myProject</h2>
    <p>This is your basic Django setup!</p>
</div>
</body>
</html>
```

And some CSS in `static\css\style.css`:
```css
body { font-family: Arial, sans-serif; background:#0879eb; }
.container { width:500px; margin:80px auto; background:white; padding:20px; border-radius:6px; box-shadow:0 0 15px rgba(0,0,0,.1); text-align:center; }
```

Now, add a view in `myApp\views.py`:
```python
from django.shortcuts import render

def home(request):
    return render(request, 'myApp/index.html')
```

## Step 6: Configuring Settings and URLs

We need to tell Django about our app and static files.

Edit `myProject\settings.py`:
- Add `'myApp'` to `INSTALLED_APPS`.
- Update `TEMPLATES` to include `'DIRS': [BASE_DIR / 'myApp' / 'templates']`.
- Add `STATICFILES_DIRS = [BASE_DIR / 'static']`.

For URLs, edit `myProject\urls.py`:
```python
from django.contrib import admin
from django.urls import path
from django.conf import settings
from django.conf.urls.static import static
from myApp.views import home

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', home),
]

if settings.DEBUG:
    urlpatterns += static(settings.STATIC_URL, document_root=settings.STATICFILES_DIRS[0])
```

## Step 7: Running Migrations and Creating a Superuser

Run database migrations:
```
python manage.py migrate
```

Create a superuser for the admin panel:
```
python manage.py createsuperuser
```
Use username `admin`, email `admin@example.com`, password `1234` for simplicity.

## Step 8: Running the Server

Finally, start the development server:
```
python manage.py runserver
```

Open `http://127.0.0.1:8000/` in your browser. You should see the welcome page! Visit `/admin/` to log in and explore Django's admin interface.

## Project Structure Overview

Here's how our project is organized:
```
myProject/
├── myApp/                    # Our main app
│   ├── migrations/           # DB changes
│   ├── templates/myApp/      # HTML files
│   │   └── index.html        # Home page
│   ├── views.py              # Page logic
│   └── ... (other app files)
├── myProject/                # Project config
│   ├── settings.py           # App settings
│   ├── urls.py               # URL routing
│   └── ...
├── static/                   # CSS, JS, images
├── manage.py                 # Django commands
├── requirements.txt          # Dependencies
└── .gitignore                # Version control ignores
```

## What's Next?

This is just the beginning! With DRF installed, you can add API endpoints by creating serializers and viewsets. For example, extend `myApp` to handle data models and expose them via REST APIs.

Remember to:
- Set `DEBUG=False` for production.
- Use a proper web server like Nginx for static files in production.
- Keep your virtual environment activated when working on the project.

If you run into issues, double-check your Python version and ensure all packages are installed correctly. Django's documentation is a great resource for deeper dives.

Have you built something with Django? Share in the comments! Happy coding!

---

*This post is based on a sample Django setup. For the full code, check out the project repository.*
