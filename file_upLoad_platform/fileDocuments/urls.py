from django.urls import path,include
from fileDocuments import views 

urlpatterns = [
    path('download/<int:pk>/', views.download_file.as_view(), name='download'),
    path('upload/',view=views.FileUpload.as_view(), name='upload'),
    path('multiple-upload/',views.MultipleFileUpload.as_view(), name='multipleUpload'),
    path('viewFiles/', views.ViewFiles.as_view(), name='viewFiles'),
    path('retrieve_content/<int:pk>/', views.RetrieveFolderContent.as_view(), name='retrieve'),
    path('delete-folder/<int:pk>/',view=views.DeleteFolder.as_view(), name='deleteFolder'),
    path('create-folder/', view= views.CreateFolder.as_view(), name='createFolder'),
    path('update-folder/<int:pk>/', view= views.UpdateFolder.as_view(), name='updateFolder'),
    path('rename-folderContent/<int:pk>/', view= views.RenameFolderContent.as_view(), name='RenameFolderContents'),
    path('delete-folder-content/<int:pk>/',view=views.DeleteFolderContent.as_view(), name='deleteFolderContent'),
    path('openFile/<int:pk>/',view=views.openFile.as_view(), name='openFiles'),
]