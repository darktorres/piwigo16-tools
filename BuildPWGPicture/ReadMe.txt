Installation:
  1: XnView must be installed http://xnview.com/
  2: Copy filesBuildPWGPicture.cmd et BuildPWGPicture.Params.txt on your choice directory
  3: Modify default parameters on file fichier BuildPWGPicture.Params.txt
    => This 2 parameters must be correctly defined:
         o DirAlbum
         o DirFTP
       It's source and destination of build pictures
  4: Copy file index.php in DirAlbum directory.
     If exist file index.php in directory DirAlbum, this file will be copied in each directories.
     It's allow to not list files contained in a directory.

Example:
Source:
F:.
+---Album
¦   +---20040915
¦   +---rub

Launch commandes:
BuildPWGPicture.cmd rub
BuildPWGPicture.cmd 20040915

Destination:
C:\DOCUMENTS AND SETTINGS\RUBEN\BUREAU\FTP
+---rub
¦   +---pwg_high
¦   +---thumbnail+---rub
+------20040915
¦   +---pwg_high
¦   +---thumbnail+---rub
