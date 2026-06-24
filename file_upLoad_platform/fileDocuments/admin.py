from django.contrib import admin

# Register your models here.
from fileDocuments import models

# from django.contrib.admin import StackedInline, ModelAdmin

### =================== Images =====================
class ImagesInline(admin.StackedInline):
  fields = ['name', 'createdTime', 'updatedTime', 'file', 'extensionType', 'folder']
  extra = 0
  model = models.Images
  readonly_fields = ['createdTime', 'updatedTime']

### =================== DocumentsFiles =====================
class DocumentInline(admin.StackedInline):
  fields = ['name', 'createdTime', 'updatedTime', 'file', 'extensionType', 'folder']
  extra = 0
  model = models.DocumentFiles
  readonly_fields = ['createdTime', 'updatedTime']

### =================== videosInline =====================
class videosInline(admin.StackedInline):
  fields = ['name', 'createdTime', 'updatedTime', 'file', 'extensionType', 'folder']
  extra = 0
  model = models.Videos
  readonly_fields = ['createdTime', 'updatedTime']

### =================== audios Files =====================
class AudiosInline(admin.StackedInline):
  fields = ['name', 'createdTime', 'updatedTime', 'file', 'extensionType', 'folder']
  extra = 0
  model = models.Audios
  readonly_fields = ['createdTime', 'updatedTime']

### =================== code Files =====================
class CodeFilesInline(admin.StackedInline):
  fields = ['name', 'createdTime', 'updatedTime', 'file', 'extensionType', 'folder']
  extra = 0
  model = models.CodeFiles
  readonly_fields = ['createdTime', 'updatedTime']


class FolderAdmin(admin.ModelAdmin):
  model = models.Folders
  inlines = [ImagesInline, DocumentInline, videosInline, AudiosInline, CodeFilesInline]
  fields= ['name']

admin.site.register((models.Documents, models.Images, models.DocumentFiles, models.Videos, models.CodeFiles))
admin.site.register(models.Folders, FolderAdmin)
