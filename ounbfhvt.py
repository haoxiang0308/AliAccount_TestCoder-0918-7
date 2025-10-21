from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with more functionality
def another_view(request):
    """
    Another example view with conditional logic.
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Dynamic Page'
    }
    
    # You can add more logic here based on request parameters
    if request.method == 'POST':
        # Handle POST request
        context['message'] = 'Received POST request'
    else:
        # Handle GET request
        context['message'] = 'Welcome to our site!'
    
    return render(request, 'another_template.html', context)