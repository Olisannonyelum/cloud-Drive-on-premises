from fileDocuments import serializers as projectSerialize
from fileDocuments import models
from rest_framework import status 
from rest_framework.exceptions import APIException

class Custom_uploadMixingException(APIException):
    status_code = status.HTTP_406_NOT_ACCEPTABLE
    default_detail = ('get_serializer_by_extesion error, either a_file is not provided or ext argument not provided')
    default_code = 'not_acceptable'

class Custom_Extension_Mismatch(APIException):
    status_code = status.HTTP_406_NOT_ACCEPTABLE
    default_detail = ('Extension Type dose not match')
    default_code = 'unknown extension type'

class Extensions:
  ''' 
  This mixin contain method and property needed for the uploaded views.
  - contain multiple extension type for proper selection of what serializer to make use of
  ---
  - The method **get_serializer_by_extension** need this list for make Serializer selections
  ```python
  def get_serializer_by_extension():
    ...
  ```
  
  '''
  video_extensions = [
    '3gp',
    'avi',
    'bdmv',
    'dat',
    'divx',
    'dvr-ms',
    'f4v',
    'flv',
    'ifo',
    'm2ts',
    'm4v',
    'mkv',
    'mov',
    'mp4',
    'mpeg',
    'mpg',
    'mts',
    'ogv',
    'qt',
    'rm',
    'rmvb',
    'sbe',
    'swf',
    'ts',
    'vob',
    'webm',
    'wmv',
    'wtv',
]
  audio_extensions = [
    '3gp',
    'aa',
    'aac',
    'aax',
    'act',
    'aiff',
    'alac',
    'amr',
    'ape',
    'au',
    'awb',
    'dct',
    'dss',
    'dvf',
    'flac',
    'gsm',
    'iklax',
    'ivs',
    'm4a',
    'm4b',
    'm4p',
    'mmf',
    'mp3',
    'mpc',
    'msv',
    'nmf',
    'ogg',
    'oga',
    'mogg',
    'opus',
    'ra',
    'rm',
    'raw',
    'rf64',
    'sln',
    'tta',
    'voc',
    'vox',
    'wav',
    'wma',
    'wv',
    #// 'webm',
    '8svx',
]
  document_extensions = [
    'txt',
    'pdf',
    'doc',
    'docx',
    'xls',
    'xlsx',
    'ppt',
    'pptx',
    'odt',
    'ods',
    'odp',
    'rtf',
    'md',
    'csv',
    'json',
    'xml',
    'yaml',
    'yml',
    'html',
    'htm',
    'log',
    'ini',
    'cfg',
    'conf',
    'reg',
]
  code_extensions = [
    'dart',
    'css',
    'js',
    'php',
    'py',
    'java',
    'c',
    'cpp',
    'h',
    'rb',
    'go',
    'rs',
    'swift',
    'kt',
    'sql',
    'bat',
    'sh',
    'ps1',
]
  executable_extensions = [
    'exe',
    'msi',
    'app',
    'deb',
    'rpm',
    'dmg',
    'bin',
]
  archive_disk_extensions = [
    'iso',
    'img',
    'nrg',
    'toast',
    'vhd',
    'vhdx',
    'vmdk',
    'ova',
    'ovf',
    'zip',
    'rar',
    '7z',
    'tar',
    'gz',
    'bz2',
    'xz',
    'zst',
    'tgz',
    'tbz2',
    'txz',
]
  image_extensions = [
    'jpg',
    'jpeg',
    'png',
    'gif',
    'bmp',
    'tiff',
    'tif',
    'webp',
    'svg',
    'ico',
    'heic',
    'psd',
    'ai',
    'eps',
    'raw',
    'cr2',
    'nef',
    'arw',
    'dng',
]
  system_misc_extensions = [
    'dat',
    'bak',
    'tmp',
    'dll',
    'so',
    'dylib',
    'sys',
    'drv',
]
  # name = ''
  def get_serializer_by_extension(self, a_file=None, ext=None):
    if a_file is None and ext is None:
       raise Custom_uploadMixingException
    extention = ext
    if(ext is  None):
       extention = a_file.name.split('.')[-1]
#############-----------------------------############
    if extention in self.video_extensions:
        #>[!TODO] use video serializer
        return (projectSerialize.VideosSerializer, models.Videos)
        pass
    elif extention in self.audio_extensions:
        #>[!TODO] use audio serializer
        return (projectSerialize.AudiosSerializer, models.Audios)
        pass

    elif extention in self.document_extensions:
        #>[!TODO] use audio documentSerializer
        return (projectSerialize.DocumentFilesSerializer, models.DocumentFiles)
        pass
    elif extention in self.code_extensions:
        #>[!TODO] use audio codeFile Serializer
        return (projectSerialize.CodeFilesSerializer, models.CodeFiles)
        pass

    elif extention in self.executable_extensions:
        #>[!TODO] use executable serializer
        return (projectSerialize.ExecutablesSerializer, models.Executables)
        pass
    elif extention in self.archive_disk_extensions:
        #>[!TODO] use Archive serializer
        return (projectSerialize.ArchiveSerializer, models.Archive)
        pass

    elif extention in self.image_extensions:
        #>[!TODO] use Image serializer
        return (projectSerialize.ImagesSerializer,models.Images)
        pass
    
    else :
      #>[!TODO] use Image serializer
      return (projectSerialize.OthersSerializer,models.Others)
      
    # raise Custom_Extension_Mismatch