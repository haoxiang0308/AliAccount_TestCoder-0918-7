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
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)


# Alternative view example with more functionality
def dynamic_view(request, param_id=None):
    """
    A Django view with parameters that renders a template.
    """
    context = {
        'param_id': param_id,
        'title': f'Dynamic Page - ID: {param_id}' if param_id else 'Dynamic Page',
        'user': request.user if request.user.is_authenticated else None
    }
    
    return render(request, 'dynamic_template.html', context)