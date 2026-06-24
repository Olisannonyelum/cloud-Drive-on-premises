from django.db import models
from uuid import uuid4
import os
from io import BytesIO
from django.core.files.storage import FileSystemStorage
from django.conf import global_settings
from django.core.files.uploadedfile import InMemoryUploadedFile
from django.utils.timezone import datetime


# Create your models here.

fs = FileSystemStorage(location='media/photos')

def fileCallable(instance, filename, **options):
    print('This is the file name to be uploaded: ', instance.file.name, f'this is also the file name: {filename}')
    
    # extract the file extension name
    ext = filename.split('.')[-1]
    # creating a random uuid name and add the extension
    filename = f'{uuid4()}.{ext}'
## NA files 
    return os.path.join('files', filename)

class Documents (models.Model):
    # title = models.CharField(max_length=)
    picture = models.ImageField(upload_to='pictures/', null=True, blank=True,storage=fs)
    file = models.FileField(upload_to=fileCallable, null=True, blank=True)
    # folder = models.ForeignKey(to=Folder, blank=False, null=False, on_delete=models.CASCADE)

class DocumentFiles(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    file = models.FileField(upload_to='documents/', null=False, blank=False)
    # Documents = models.ManyToManyField(to=Documents,related_name='documents')
    createdTime = models.DateTimeField(auto_now_add=True, )
    updatedTime = models.DateTimeField(auto_now=True)
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    folder = models.ForeignKey(to='Folders', blank=False, null=False, on_delete=models.CASCADE, related_name='documents')
    # createdDate = models.DateField()

class Folders(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    createdTime = models.DateTimeField(auto_now_add=True, )
    updatedTime = models.DateTimeField(auto_now=True)
    def __str__(self):
        return self.name
    pass

class Images (models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    createdTime = models.DateTimeField(auto_now_add=True)
    updatedTime = models.DateTimeField(auto_now=True)
    # Documents = models.ManyToManyField(to=Documents,related_name='pictures')
    file = models.FileField(upload_to='pictures/', null=False, blank=False)
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    folder = models.ForeignKey(to=Folders, blank=False, null=False, on_delete=models.CASCADE, related_name='images')
    
    def __str__(self):
        return self.name

    pass

class Videos(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    file = models.FileField(upload_to='videos/', null=False, blank=False)
    createdTime = models.DateTimeField(auto_now_add=True)
    updatedTime = models.DateTimeField(auto_now=True)
    # Documents = models.ManyToManyField(to=Documents,related_name='videos')
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    folder = models.ForeignKey(to=Folders, blank=False, null=False, on_delete=models.CASCADE, related_name='videos')
    pass

class Audios(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    file = models.FileField(upload_to='Audios/', null=False, blank=False)
    createdTime = models.DateTimeField(auto_now_add=True)
    updatedTime = models.DateTimeField(auto_now=True)
    # Documents = models.ManyToManyField(to=Documents,related_name='Audios')
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    folder = models.ForeignKey(to=Folders, blank=False, null=False, on_delete=models.CASCADE, related_name='audios')

class Others(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    file = models.FileField(upload_to='others/', null=False, blank=False)
    createdTime = models.DateTimeField(auto_now_add=True)
    updatedTime = models.DateTimeField(auto_now=True)
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    # Documents = models.ManyToManyField(to=Documents,related_name='others')
    folder = models.ForeignKey(to=Folders, blank=False, null=False, on_delete=models.CASCADE, related_name='otherFiles')


class CodeFiles(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    file = models.FileField(upload_to='codeFiles/', null=False, blank=False)
    createdTime = models.DateTimeField(auto_now_add=True)
    updatedTime = models.DateTimeField(auto_now=True)
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    folder = models.ForeignKey(to=Folders, blank=False, null=False, on_delete=models.CASCADE, related_name='codeFiles')

class Executables(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    file = models.FileField(upload_to='executable/', null=False, blank=False)
    createdTime = models.DateTimeField(auto_now_add=True)
    updatedTime = models.DateTimeField(auto_now=True)
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    folder = models.ForeignKey(to=Folders, blank=False, null=False, on_delete=models.CASCADE, related_name='executable')

class Archive(models.Model):
    name = models.CharField(max_length=100, blank=False, null=False)
    createdTime = models.DateTimeField(auto_now_add=True)
    updatedTime = models.DateTimeField(auto_now=True)
    file = models.FileField(upload_to='archive/', null=False, blank=False)
    extensionType = models.CharField(max_length=100, blank=False, null=False)
    folder = models.ForeignKey(to=Folders, blank=False, null=False, on_delete=models.CASCADE, related_name='archive')
