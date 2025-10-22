from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'My Page',
        'content': 'Welcome to my Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'my_template.html', context)


def another_view(request):
    """
    Another example view that renders a different template.
    """
    context = {
        'page_title': 'Another Page',
        'message': 'This is another page in our application.'
    }
    
    return render(request, 'another_template.html', context)