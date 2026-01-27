from django.shortcuts import render

def e3920625a3_view(request):
    """
    Django view that renders a template.
    
    Args:
        request: The HTTP request object
        
    Returns:
        HttpResponse with rendered template
    """
    context = {
        'message': 'Hello from the randomly named view!',
        'user': request.user if request.user.is_authenticated else None
    }
    return render(request, 'e3920625a3_template.html', context)