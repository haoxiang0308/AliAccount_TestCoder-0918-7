from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered with Django',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

def another_view(request):
    """
    Another example view with different template
    """
    context = {
        'message': 'Hello from Django view!',
        'user_count': 42
    }
    
    return render(request, 'another_template.html', context)