from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view with more complex logic
def detailed_view(request, item_id=None):
    """
    A Django view with parameters that renders a template.
    """
    # Example of processing data before rendering
    if item_id:
        # In a real application, you might fetch data from a database
        item_data = {
            'id': item_id,
            'name': f'Item {item_id}',
            'description': f'Description for item {item_id}'
        }
    else:
        item_data = None
    
    context = {
        'item': item_data,
        'title': 'Detailed View'
    }
    
    return render(request, 'detailed_template.html', context)