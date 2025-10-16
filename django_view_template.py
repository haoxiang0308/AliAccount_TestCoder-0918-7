from django.shortcuts import render
from django.http import HttpResponse


def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)


# Alternative view example with more functionality
def another_view(request):
    """
    Another example view with conditional logic
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Current Time Page'
    }
    
    if request.method == 'POST':
        # Handle POST request
        context['message'] = 'Form submitted successfully!'
    else:
        # Handle GET request
        context['message'] = 'Please submit the form'
    
    return render(request, 'time_template.html', context)