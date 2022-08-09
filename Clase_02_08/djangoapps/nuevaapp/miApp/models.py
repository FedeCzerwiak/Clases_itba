from django.db import models

# Create your models here.

class Members(models.Model):
    primernombre = models.CharField(max_length=255)
    apellidopaterno = models.CharField(max_length=255)
