from django.shortcuts import render

from rest_framework import status
from rest_framework.response import Response
# Create your views here.
from rest_framework.views import APIView
from fileDocuments.models import Documents
from django.shortcuts import get_object_or_404
from django.http.response import FileResponse
from rest_framework.parsers import MultiPartParser, FileUploadParser
from fileDocuments.serializers import DocumentsSerializer
from django.core.files.base import ContentFile
from django.core.files.storage import default_storage, FileSystemStorage
from rest_framework.settings import settings
from django.core.files.uploadedfile import UploadedFile
from django.core.files.storage import Storage
# from file_upLoad_platform.fileDocuments.extensions import Extensions
from fileDocuments.mixins.uploadMixing import Extensions
from django.core.files.base import File
from rest_framework.exceptions import APIException

class ExtensionType(APIException):
    status_code = status.HTTP_403_FORBIDDEN
    default_code = ('Extension Type Unknown')
    default_detail = 'UNKNOWN EXTENSION'



class download_file(APIView):
    def get(self, request, pk, **Kwargs):
        obj = get_object_or_404(Documents, id=pk)
        print(obj.file.name,'..............................')
        file = obj.file.open()
        _response =  FileResponse(file, as_attachment=True,)
        _response['content_type'] ='application/png'
        return _response
    
from pathlib import Path

class FileUpload(APIView):
    parser_classes = [MultiPartParser]
    def post(self, request, **kwargs):
        file = self.request.FILES.get('file', None)
        if file is None:
            return Response('Bad Upload',status=status.HTTP_417_EXPECTATION_FAILED)


        

        return Response('OK', status=status.HTTP_200_OK, content_type='application/json')

from fileDocuments.models import Folders
#!>[!ATTENTION]
class MultipleFileUpload(APIView, Extensions):
    parser_classe=[MultiPartParser]
    def post(self, request, **kwargs):
        folder_instance = None 
        files = self.request.FILES.getlist('files', None)
        folderName = self.request.data.get('folder', None)
        # print(folderName,'.........................')
        
        #*>[!note] ===============TESTING IF FOLDER EXIT AND HANDLING IT IF IT DOSE NOT EXITS============
        
        if folderName is not None:
            folder_instance, _ = Folders.objects.get_or_create(name=folderName)
        elif folderName is None:
            folder_instance, _ = Folders.objects.get_or_create(name='root')


        #*>[!note] ===============|..ACTION WHEN FILE IS NOT EMPTY..|============
        '''
        This action contain the get_serializer_by_extension that look at the file extension 
        and return the appropriate serializer to be use on the deserialization.
        >[!Note]: file extension is mandatory.
        '''

        if files is not None:
            for file in files:
                serializeObj, _ = self.get_serializer_by_extension(a_file=file)                
                name = file.name.split('.')[0]
                ## >[!ATTENTION] raise exception if file have no extension type
                if name is None:
                    raise ExtensionType
                extension = file.name.split('.')[-1]
                data={
                    'name':name,
                    'file':file,
                    'extensionType': extension,
                    'folder': folder_instance.id
                }
                # print(data)
                serializer_Instance = serializeObj(data=data)
                #// print(serializer_Instance.data,',,,,,,,,,,,,,,,')
                
                if serializer_Instance.is_valid(raise_exception=True):
                    print(serializer_Instance.validated_data)
                    #// print('............,',folder_instance.id,'...................')
                    serializer_Instance.save()
                    pass
                else:
                    print('Validation errors:', serializer_Instance.errors)  # Add this to see errors

            print([file.name.split('.')[-1] for file in files ])
            #// print(files)
            return Response('Nice', status=status.HTTP_200_OK)
        return Response('No file provided', status=status.HTTP_400_BAD_REQUEST)

from rest_framework.generics import GenericAPIView,ListAPIView,RetrieveAPIView
from fileDocuments import serializers as projectSerializer

#![!VIEW FILES]
class ViewFiles(APIView):
    # serializer_class = serializers.FolderSerializer
    def get(self, request, *args, **kwargs):
        queryset = Folders.objects.all()
        # rootContent = Folders.objects.rel self.queryset.filter(name='root').exists()
        serializerObj = projectSerializer.FolderSerializer(queryset, many=True, context={'request': self.request})
        return Response(serializerObj.data,)
 
    
#!>[!FILE CONTENTS] 
class RetrieveFolderContent(APIView):
    def get(self, request, pk):
        instance = get_object_or_404(Folders, id=pk)
        content = {}
        
        # Get all reverse relations from Folders model
        for field in instance._meta.get_fields():
            if field.one_to_many and hasattr(field, 'related_name'):
                related_name = field.related_name
                related_manager = getattr(instance, related_name)
                
                # Try to find matching serializer (e.g., Images → ImagesSerializer)
                serializer_name = f"{field.related_model.__name__}Serializer"
                # print(serializer_name,'.............')
                if hasattr(projectSerializer, serializer_name):
                    # print('Pass:', serializer_name)
                    serializer_class = getattr(projectSerializer, serializer_name)
                    content[related_name] = serializer_class(related_manager.all(), many=True, context={'request': request}).data
        # if content :
        #     return Response()
        
        return Response(content)
    
from rest_framework.generics import DestroyAPIView, CreateAPIView,UpdateAPIView
#!>[!DELETE VIEW 🗑]
class DeleteFolder(DestroyAPIView):
    queryset = Folders.objects.all()
    serializer_class = projectSerializer.FolderSerializer
    lookup_field = 'pk'

#!>[!DELETE VIEW FOR Files 🗑]
class DeleteFolderContent(DestroyAPIView,Extensions):
    # # queryset = Folders.objects.all()
    # # serializer_class = projectSerializer.FolderSerializer
    lookup_field = 'pk'
    
    def delete(self, request, *args, **kwargs):
        extension = self.request.data.get('extension',None)
        if(extension is None):
            raise ExtensionType
        self.serializer_class, self.queryset =  self.get_serializer_by_extension(ext=extension)
        return super().delete(request, *args, **kwargs)


#!>[!CREATE VIEW ]    

class CreateFolder(CreateAPIView):
    serializer_class = projectSerializer.FolderSerializer
    queryset = Folders.objects.all()
    lookup_field = 'pk'

#!>[!UPDATE VIEW ]    
class UpdateFolder(UpdateAPIView):
    serializer_class = projectSerializer.FolderSerializer
    queryset = Folders.objects.all()
    lookup_field = 'pk'


#!>[!UPDATE VIEW FOR FOLDER CONTENT ]    
# class RenameFolderContent(UpdateAPIView,Extensions):
#     # serializer_class = projectSerializer.FolderSerializer
#     # queryset = Folders.objects.all()
#     lookup_field = 'pk'

#     def put(self, request, *args, **kwargs):
#         # extension = self.request.data['extension']
#         print(extension := self.request.query_params.get('ext',None),'.........')
#         self.serializer_class, self.queryset =  self.get_serializer_by_extension(ext=extension)
#         return super().put(request, *args, **kwargs)
from django.core.exceptions import BadRequest

class RenameFolderContent(APIView,Extensions):
    def put(self,request, **kwargs):
        fileID = kwargs.get('pk', None)
        name = request.data.get('name', None)
        # Todo if the client dose not provide fileID and name raise exception 'BadRequest'
        if fileID is None or name is None:
            print('field: fileID and name Not provided')
            raise BadRequest
        extension = self.request.query_params.get('ext',None)
        modelObjSer, modelObj = self.get_serializer_by_extension(ext=extension)
        instance = modelObj.objects.get(id=fileID)
        # Todo performing field base update
        instance.name = name
        instance.save()
        return Response('Updated')


#!>[!VIEW FOR VIEWING FILE CONTENTS] 
class openFile(APIView,Extensions):
    def get(self, request, pk):
        ext = request.query_params.get('ext', None)
        if ext is None:
            raise BadRequest()
        print('this is the extesiontype:',ext)
        print(ext in self.video_extensions)
        print('mp4' == str(ext))
        matchSerializer,matchModel = self.get_serializer_by_extension(ext=ext)
        # instance = matchModel.objects.get(id=pk)
        instance = get_object_or_404(matchModel, id = pk)
        fieldFile = instance.file
    
        return FileResponse(fieldFile.open(),filename=fieldFile.name, )