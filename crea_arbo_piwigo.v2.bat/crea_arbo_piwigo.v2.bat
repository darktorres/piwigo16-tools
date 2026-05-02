@echo off
cls

rem ----------------------------------------------------
rem --           ici définir les variables :          --
rem ----------------------------------------------------

rem -- dossier ou se trouve nconvert.exe. attention pour vista et seven --
rem set Dirnconvert="C:\Program Files\XnView\nconvert.exe"
set Dirnconvert="C:\Program Files (x86)\XnView\nconvert.exe"

rem -- extension des fichiers. exemple : *.jpg ou *.* pour tous --
set in=*.jpg *.jpe *.gif *.bmp *.png *.tif *.tiff

rem -- dossier de sortie se trouvant dans le même répertoire que le dossier ou les fichiers envoyé(s) en entrée --
rem -- à tester : pouvoir remonter dans le dossier parent et plus. ou pas. --
set dest=convertis

rem -- cette variable est juste là pour indiquer si on travaille avec des fichiers ou un répertoire --
set i=two

rem -- options de traitement et de redimensionnement communes --
rem -- l'option "-jpegtrans exif" bypass tout le reste (quand l'image est déjà bien orientée en tout cas) ! --
rem -- Du coup rien n'est traité. Cette option doit donc être désactivé et l'orientation gérée à part (voir plus bas) --
set OPT=-opthuff -i -rflag decr -rexifthumb -keep_icc -keepcspace -rtype lanczos -ratio -dct 2 -subsampling 2 -32bits -quiet

set CONV1=%Dirnconvert% -q 80 %OPT% -resize 800 800 -rmeta -out jpeg -o %dest%\%%.jpg
set CONV2=%Dirnconvert% -q 80 %OPT% -resize 128 128 -rmeta -out jpeg -o %dest%\thumbnail\TN-%%.jpg
set CONV3=%Dirnconvert% -q 95 %OPT% -out jpeg -o %dest%\pwg_high\%%.jpg

rem ----------------------------------------------------
rem --          traitement des répertoires:           --
rem ----------------------------------------------------

rem --  la meilleure technique que j'ai trouvé pour vérifier si il s'agit d'un répertoire  --
rem --  litéralement : si le premier élément de la liste ne contient rien ou contient n'importe quoi alors ...  -- 
rem --  On en déduit que c'est un "contenant" donc un répertoir  --
if exist %1\nul set i=one
if exist %1\* set i=one
rem -- place l'"action" dans le répertoire des images --
if %i%==1 (cd /d %1) else (cd /d %~dp1)

md %dest%
md %dest%\thumbnail
md %dest%\pwg_high


if %i%==one (
echo répertoire : %1
set entre=%1\%in%
) else (
echo liste : %*
set entre=%*
)
echo.
call :traitement %entre%
goto :eof

echo.

rem --------------------------------------------------
rem --          traitement des fichiers :           --
rem --------------------------------------------------
:traitement
@SETLOCAL ENABLEDELAYEDEXPANSION
@IF ERRORLEVEL 1 echo Unable to enable extensions

rem @echo.
rem @echo conversion d'une selection de fichiers
@echo liste : !entre!
@echo.


rem -- Boucle fichiers --
@for %%Z in (%entre%) do (
@echo                     -      -*-      -*-      -*-      -
@echo traitement de %%Z

@set W=
@set H=
@set W2=
@set H2=
@set info=
@set Y=%%~nxZ

rem -- On enleve les espaces vides dans les noms de fichiers --
@set renam=!Y: =_!
ren "%%~Z" !renam!
@set Y="%%~dpZ!renam!"

@set info=!Dirnconvert! -info !Y!
@rem echo           ------ & @echo !info! : & !info! & echo. & echo           ------ & echo.

rem --          Test présence fichier           --
rem -- Attention : il n'y a test que de l'image "normal" --
@if NOT EXIST "!dest!\%%~nxZ" (
@echo off
%CONV1% !Y!
%CONV2% !Y!

rem -- traitement des images Hautes Définitions, avec gestion des formats atypiques (panorama, carré) --
rem -- un tri est fait en comparant hauteur et largeur, informations tirées de "nconvert -info" --
rem -- Après divers essais 4 possibilités sont gardées : --
rem -- - format horizontale, montages/panorama ou non --
rem -- - format verticale, montages/panorama ou non --
rem -- les formats plus proche du carré sont pour moi des montages, en fixant leur plus petite dimension --
rem -- et en laissant l'autre "flottante" j'ai globalement plus de "matière" comme pour les panoramas, --
rem -- ce qui est un choix personnel. Ca me semble "universel" néanmoins. --

rem --        extraction des info "width" et "height"        --
for /F "usebackq tokens=1-2 delims=: " %%A in (`@!info!`) do (
if %%A==Width (
set W=%%B
rem echo W=!W!
)
if %%A==Height (
set H=%%B
rem echo H=!H!
)
)

rem -- Tri par comparaison & traitement adapté au ratio width/height --
rem -- J'utilise les dimensions du format maxi, aproximativement 3/2 (ratio=0.67) --
rem -- Attention ! le ratio exact change très légèrement après réduction (ex : thumbnail ratio=0.66) ! --
rem -- D'ou l'utilisation des chiffres 4256 et 2832, qui offre assez de précision pour être universels --
@set /A H2=!H!*4256/2832
@set /A W2=!W!*4256/2832

rem -- A savoir : l'utilisation de la division ne donne QUE des chiffres entier -> erreur potentielle ! --
rem -- mon système de calcul évite donc ce problème, tout en gardant assez de précision --

rem @echo      -------
if !W! GEQ !H! (
	if !W! GTR !H2! (
		rem echo image horizontale et panoramique, utilisation de la formule "%%CONV2%% -resize 0 851 !Z!"
		%CONV3% -resize 0 851 !Y!
	) else (
		rem echo image horizontale, utilisation de la formule "%%CONV2%% -resize 1280 0 !Z!"
		%CONV3% -resize 1280 0 !Y!
	)
) else (
	if !H! GTR !W2! (
		rem echo image verticale et panoramique, utilisation de la formule "%%CONV2%% -resize 851 0 !Z!"
		%CONV3% -resize 851 0 !Y!
	) else (
		rem echo image verticale, utilisation de la formule "%%CONV2%% -resize 0 1280 !Z!"
		%CONV3% -resize 0 1280 !Y!
	)
)
echo %%~nxZ traite
) else (
echo %%~nxZ existe deja
)
rem echo.
rem --       Fin test présence fichier       --
)
rem --          Fin boucle fichiers          --
echo fin de traitement
@ENDLOCAL
echo.
echo -------------------------------------------------------------------------
echo.

:end
echo operation terminee :)
dir *.* /s > contenu.txt
pause>nul