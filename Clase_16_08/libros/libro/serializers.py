from rest_framework import serializers
from .models import Libro
from django.contrib.auth.models import User

class LibroSerializer(serializers.ModelSerializer): 
    owner = serializers.ReadOnlyField(source='owner.username')
    
    class Meta: 
        model = Libro 
        #indicamos que use todos los campos 
        fields = "__all__" 
        #les decimos cuales son los de solo lectura 
        read_only_fields = ( 
            "id", 
            "created_at", 
            "updated_at", 
        ) 

class UserSerializer(serializers.ModelSerializer): 
    libros = serializers.PrimaryKeyRelatedField(many=True, queryset=Libro.objects.all()) 

    class Meta:
        model = User 
        fields = ['id', 'username', 'libros']  