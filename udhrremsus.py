from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template with dynamic content
    """
    # Sample data to pass to the template
    context = {
        'title': 'My Django Page',
        'welcome_message': 'Welcome to our website!',
        'features': [
            'Feature 1: Easy to use',
            'Feature 2: Scalable',
            'Feature 3: Secure'
        ],
        'show_ads': False
    }
    
    # Render the template with the context data
    return render(request, 'my_template.html', context)

def about_view(request):
    """
    Another example view with different template
    """
    context = {
        'page_title': 'About Us',
        'about_content': 'This is the about page content.',
        'team_members': ['Alice', 'Bob', 'Charlie']
    }
    
    return render(request, 'about.html', context)