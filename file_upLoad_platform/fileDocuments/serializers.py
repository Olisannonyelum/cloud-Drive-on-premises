from rest_framework import serializers, exceptions
from fileDocuments import models
from rest_framework.exceptions import APIException
from rest_framework import status

class Custom_NotAcceptable(APIException):
    status_code = status.HTTP_406_NOT_ACCEPTABLE
    default_detail = ('Could not satisfy the acceptable extension')
    default_code = 'not_acceptable'
  
class fileSizeNotAllow(APIException):
    status_code = status.HTTP_406_NOT_ACCEPTABLE
    default_detail = ('File size exceed limit')
    default_code = 'not_acceptable'

class DocumentsSerializer(serializers.ModelSerializer):
  class Meta:
    model = models.Documents
    fields = '__all__'
  
  def validate(self, attrs):
    list_of_valid_extension = ['pdf', 'txt', 'png', 'jpg', 'md', 'mp3', 'mp4', 'mkv', 'wav']
    # print(attrs)
    # return super().validate(attrs)
    file = attrs.get('file', None)
    print(type(file.size), 'this is the size of the file')
    ext = file.name.split('.')[-1]
    if ext is None:
      raise exceptions.NotAcceptable
    # testing if file system is valid
    if ext not in list_of_valid_extension:
      raise Custom_NotAcceptable
    return attrs 
  
  def validate_file(self, value):
    print(value.size, 'The file size')
    if value.size > 120999:
      raise fileSizeNotAllow
    return value
    
    
  
from fileDocuments import models
from rest_framework.reverse import reverse
from django.shortcuts import get_object_or_404


##### ========================FOLDERS===============================================  
class FolderSerializer(serializers.ModelSerializer):
  content = serializers.SerializerMethodField()
  
  class Meta:
    fields = '__all__'
    model = models.Folders
   

  def get_content(self, obj):
    request = self.context.get('request')
    return reverse(request=request, kwargs={'pk': obj.id}, viewname='retrieve')



##### ========================DOCUMENT===============================================
class DocumentFilesSerializer(serializers.ModelSerializer):
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  #*[!ATTENTION] for the Nested model Folder
  # folder = serializers.CharField() 
  class Meta:
    fields = '__all__'
    model = models.DocumentFiles
    
  
  def create(self, validated_data):
    return super().create(validated_data)

##### ========================IMAGES===============================================
class ImagesSerializer(serializers.ModelSerializer):
  #*[!ATTENTION] for the Nested model Folder
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  # folder = serializers.CharField() 
  class Meta:
    fields = '__all__'
    model = models.Images
    # exclude = ['file']
    # depth = 1

  def create(self, validated_data):
    print('this is the validated data:', validated_data)
    return super().create(validated_data)
##### =======================VIDEOS================================================
class VideosSerializer(serializers.ModelSerializer):
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  #*[!ATTENTION] for the Nested model Folder
  # folder = serializers.CharField() 
  class Meta:
    fields = '__all__'
    model = models.Videos
  
  def create(self, validated_data):
    return super().create(validated_data)
##### =======================AUDIOS================================================

class AudiosSerializer(serializers.ModelSerializer):
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  #*[!ATTENTION] for the Nested model Folder
  # folder = serializers.CharField() 
  class Meta:
    fields = '__all__'
    model = models.Audios
  
  def create(self, validated_data):
    return super().create(validated_data)

##### ======================OTHERS=================================================

class OthersSerializer(serializers.ModelSerializer):
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  #*[!ATTENTION] for the Nested model Folder
  # folder = serializers.CharField() 
  class Meta:
    fields = '__all__'
    model = models.Others
  
  def create(self, validated_data):
    return super().create(validated_data)
  
##### ======================CODE FILES=================================================

class CodeFilesSerializer(serializers.ModelSerializer):
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  #*[!ATTENTION] for the Nested model Folder
  # folder = serializers.CharField() 
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  class Meta:
    fields = '__all__'
    model = models.CodeFiles
  
  def create(self, validated_data):
    return super().create(validated_data)
  
##### =================EXECUTABLES======================================================

class ExecutablesSerializer(serializers.ModelSerializer):
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  #*[!ATTENTION] for the Nested model Folder
  # folder = serializers.CharField() 
  class Meta:
    fields = '__all__'
    model = models.Executables
  
  def create(self, validated_data):
    return super().create(validated_data)
##### ====================ARCHIVE===================================================

class ArchiveSerializer(serializers.ModelSerializer):
  openFile = serializers.HyperlinkedIdentityField(
    view_name='openFiles',
    lookup_field = 'pk'
  )
  #*[!ATTENTION] for the Nested model Folder
  # folder = serializers.CharField() 
  class Meta:
    fields = '__all__'
    model = models.Archive
  
  def create(self, validated_data):
    return super().create(validated_data)