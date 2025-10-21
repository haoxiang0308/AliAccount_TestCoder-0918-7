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
    
    # Render the template with the context
    return render(request, 'sample_template.html', context)

# Alternative view example with conditional logic
def conditional_view(request):
    """
    A Django view with more complex logic
    """
    import random
    
    context = {
        'random_number': random.randint(1, 100),
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False,
        'page_title': 'Dynamic Page'
    }
    
    return render(request, 'dynamic_template.html', context)