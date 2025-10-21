from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with more functionality
def home_view(request):
    """
    A home page view that renders a template with dynamic data
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Home Page',
        'welcome_message': 'Welcome to our Django application!'
    }
    
    return render(request, 'home.html', context)