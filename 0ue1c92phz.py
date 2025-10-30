from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    A Django view that renders a template with context data.
    """
    context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our Django application!',
        'features': [
            'Feature 1: User Authentication',
            'Feature 2: Data Management',
            'Feature 3: Responsive Design'
        ]
    }
    return render(request, 'home.html', context)


def about_view(request):
    """
    A Django view for the about page.
    """
    context = {
        'page_title': 'About Us',
        'company_info': 'We are a company dedicated to providing excellent web solutions.',
        'team_size': 10
    }
    return render(request, 'about.html', context)