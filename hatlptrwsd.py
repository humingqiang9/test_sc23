from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django View!',
    }
    return render(request, 'template.html', context)

# Alternative function-based view
def another_view(request):
    """
    Another example of a Django view that renders a template.
    """
    # You can pass data to the template through the context
    context = {
        'page_title': 'My Django Page',
        'content': 'This is content passed from the view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'template.html', context)

# Class-based view example
from django.views.generic import TemplateView

class SampleTemplateView(TemplateView):
    template_name = 'template.html'
    
    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['title'] = 'Class-based View'
        context['message'] = 'Hello from Class-based View!'
        return context