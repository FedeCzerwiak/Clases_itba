from django.contrib import admin
from .models import Libro

# Register your models here.
class LibroAdmin(admin.ModelAdmin):
    readonly_fields = ('create_at', 'updated_at')

admin.site.register(Libro)


