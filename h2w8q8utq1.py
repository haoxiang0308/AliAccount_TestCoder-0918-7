from django.shortcuts import render
from django.http import HttpResponse
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def sample_view(request):
    """
    A Django view that renders a template.
    This is a sample view function that demonstrates how to render a template
    with context data in Django.
    """
    # Example context data to pass to the template
    context = {
        'title': 'Sample Django View',
        'message': 'Hello from the Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3'],
    }
    
    # Log that the view was accessed
    logger.info(f"Sample view accessed by {request.META.get('REMOTE_ADDR', 'unknown')}")
    
    # Render the template with context
    try:
        return render(request, 'sample_template.html', context)
    except Exception as e:
        logger.error(f"Error rendering template: {e}")
        # Fallback response if template doesn't exist
        return HttpResponse("Template not found", status=404)


def another_view(request):
    """
    Another example view that demonstrates different template rendering.
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is another example view.'
    }
    
    return render(request, 'another_template.html', context)