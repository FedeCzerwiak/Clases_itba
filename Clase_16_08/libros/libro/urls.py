from django.contrib import admin
from django.urls import path
from .views import LibroDetails, LibroList, UserList, UserDetail

urlpatterns = [
    path('api/librospost', LibroList.as_view()),
    path('api/libros/<int:pk>', LibroDetails.as_view()),
    path('api/libroslist', LibroDetails.as_view()), 
    path('api/users/', UserList.as_view()), 
    path('api/users/<int:pk>', UserDetail.as_view()), 
]

