# from django.shortcuts import render
# from django.views import View
from django.views.generic import TemplateView
import datetime

class DashboardView(TemplateView):
    template_name = 'dashboard.html'

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['table'] = [
                {
                    'cliente_id': 1,
                    'fecha': datetime.datetime.fromtimestamp(1738137600),
                    'valor': 100,
                    'metrica': 'A',
                },
                {
                    'cliente_id': 2,
                    'fecha': datetime.datetime.fromtimestamp(1738051200),
                    'valor': 200,
                    'metrica': 'B',
                },
                {
                    'cliente_id': 3,
                    'fecha': datetime.datetime.fromtimestamp(1737964800),
                    'valor': 300,
                    'metrica': 'C',
                },
                {
                    'cliente_id': 4,
                    'fecha': datetime.datetime.fromtimestamp(1737878400),
                    'valor': 400,
                    'metrica': 'D',
                },
                {
                    'cliente_id': 5,
                    'fecha': datetime.datetime.fromtimestamp(1737792000),
                    'valor': 500,
                    'metrica': 'E',
                },
            ]
        return context
