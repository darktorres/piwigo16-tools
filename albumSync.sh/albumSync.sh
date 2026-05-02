#!/bin/bash
#set -x
#
# Yionel 	: contact@yionel.fr
# created	: 2011/08/27
# modified  : 2011/09/18
#
# Script "albumSync" pour retailler les photos pour piwigo
# qui prend en compte si la photo est verticale ou non
# Il prend en argument le repertoire en absolu ou relatif
# ou sont stockées les images 
#
# l'envoi du fichier se fait en scp par une clé publique. Le client sera
# connu du serveur pour éviter la demande de connexion (yes/no).
# l'envoi peut se faire en local
# Le script log les erreurs dans /home/$USER/.albumsSync/error.log
# et le détail des opérations dans /home/$USER/.albumsSync/details.log
#
#
# v0.4
#  + choix du transfert des fichiers en local/ssh (merci Maxime)
#  + prise en compte de l'orientation de l'image (merci Maxime) mais cela n'a pas l'air de marcher (?)
#  + ajout de log dans le repertoire ~/user/.albumsSync/details.log avec logrotate
#  + prise en compte des noms images avec espace et caractères spéciaux (support de /[a-z0-9_-.]/i)
#  + renommage des variables pour plus de clareté
#  + gestion des erreurs des commandes sensibles (mkdir,tar,scp...)
#
# v0.3
#  + synchro de la gallerie
#  + gestion des caractères spéciaux de l'album
#
# v0.2
#  + traitement des images dans un repertoire à part
#  + packetage du lot
#  + envoi sur le serveur d'hebergement
#  + recherche du nom du répertoire courant
#
# v0.1
#  + conversion de l'image en fonction de la largeur / hauteur
#
# TODO
#  - prise en compte d'un fichier de ~/user/.albumsSync/albumsSync.ini 
#  - prendre en compte la compression de fichier
#  - calculer le temps de retail+compression+envoi
#  - prendre en compte n album en argument
#  - prendre en compte si le répertoire existe sur le serveur
#  - prendre en compte des options
#  - vérifier la place disque
#  - prendre en compte un mot de passe
#  - gestion du multilangue lors du passage en python 
#  - enlever le sous domaine du server (www ou autre)
#  - gérer le temps de programme du script
#  - vérifier la présence de curl
#  - gérer si album public ou privé
#  - supprimer caractères spéciaux sur l'image à convertir
#  - écraser o/n répertoire piwigo
#
# Copyright (c) 2011 AlbumsSync Lionel Jamme, Maxime ;) 
# http://www.lionel-jamme.fr
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
##

# conf serveur
server=			 			# serveur ou est hébergé les images
userssh=					#
port=	 					# par defaut 22

# conf piwigo
serverpiwigo=				# nom du serveur piwigo
cheminpiwigo= 				# répertoire absolu vers gallerie sur le server piwigo /***/gallerie
loginpiwigo=				# login de Piwigo
passpiwigo=			 		# mot de passe de Piwigo

# conf
transfertmode=ssh			# ssh/local
xcompress=0 				# (0/1)
debug=1						# (0/1) empêche la suppression des fichiers tmp
verbose=1					# (0/1) ajoute le traitement des fichiers

# divers
version=0.4					# 
help="copyright (c) 2011 Lionel Jamme version $version"

# commande
curl=/usr/bin/curl
convert=/usr/bin/convert

# taille des images souhaité
thumbnailwidth=128; thumbnailheight=106
normalwidth=880;  	normalheight=660
hdwight=4288; 		hdheight=2848
########################################################################


# on cherche des arguments en paramètre
	
##

# paramètres piwigo
declare -a img=(JPEG PNG GIF TIFF)
dirA="thumbnail"
dirC="pwg_high"

# autres param
scripthome="/home/$USER/.albumSync"

#### functions
function err() {
	date=`date "+%Y-%m-%d %T"`
	if [ $1 -ne 0 ]; then
		echo "$date > $2" >> "$scripthome/error.log" 1>&2
		exit 1
	else
		if [ "$verbose" = "1" -o "$3" = 1  ]; then
			echo "$2" 
			echo "$date > $2" >> "$scripthome/details.log"
		fi
	fi
}
function resize () {
	width=$1
	file=$2
	destination=$3
	convert -resize $width $file $destination
	err $? "	Conversion '$file' largeur=$width"
	mogrify -auto-orient $destination
	err $? "	Orientation auto '$file'"
}
# fonction transfertSSH : tar + copie des fichiers d'un repertoire vers la destination via ssh
# param 1 = repertoire source
# param 2 = repertoire de travail
function transfertSSH () {
	ficcib=$1
	dirsrc="$2/$1"
	dircib=$cheminpiwigo
	dirtmp=$2
	if [ "$port" = "" ]; then port=22; fi
	
	tar cf "$dirsrc.tar" "$ficcib"
	err $? "Archivage '$ficcib'" 1
	
	scp -P$port "$dirsrc.tar" $userssh@$server:$dircib
	err $? "Envoi du paquet '$dirsrc.tar'" 
	
	ssh -p$port $userssh@$server "bash -c \"cd $dircib;rm -rf $ficcib /dev/null 2&>1;tar xf $ficcib.tar;rm -f $ficcib.tar\""
	err $? "Connexion au serveur : éxécution de commandes" 1
}
function transfertLocal () {
	dirsrc=$1
	dircib=$2
	cp -R "$dirsrc" "$dircib"
	err $? "Copie de '$dirsrc' vers '$dircib'"
}
function verifCMD () {
	for bin in $@; do if [ ! -f "$bin" ]; then err 0 "$bin introuvable"; fi done
}
function main () {
	
	if [ ! -e $scripthome ]; then
		mkdir $scripthome
		err $? "Création du répertoire '$scripthome'" 
		
		echo "# configuration du logrotate pour la sauvegarde des détails des logs

$scripthome/details.log* {
daily
nocompress
rotate 7
notifempty
}" > "$scripthome/logrotate.cfg"

	fi
	
	verifCMD $curl $convert
	
	if [ "$1" = "" ]; then
		err 1 "Il faut un répertoire en argument []"
	elif [ -d "$1" ]; then
		traitement=0
		album=$1
		
		# suppression du dernier / si il existe
		if [ $(echo -n $1 | tail -c 1) = / ]; then
			album=${album%/*}
		fi
		
		# on garde le dernier dossier qui est le dossier courant
		currentdir=${album##*/}
		
		cd "$1"
		
		# on filtre le nom du répertoire pour n'accepter que [a-zA-Z0-9._-] pour piwigo.
		dircible=`echo $currentdir | sed -e "y/ÀÂÄâäàÊËÈÉéèêëÎÏîïÔÖôöÛÜûüùŶŸŷÿ/AAAaaaEEEEeeeeIIiiOOooUUuuuYYyy/; s/[ \t]/_/g; s/[^0-9a-zA-Z_.-]//g"`
		err $? "Traitement d'une chaine '$dircible'"
			
		for file in *; do
			if [ -d "$file" ]; then
				if [ $verbose -eq 1 ]; then echo -n "d"; fi
			else
				# test si le fichier est une image
				fichier=`file "$file" | cut -d: -f2 | cut -d " " -f2`
				
				ok=0
				for j in ${img[*]}; do 
					if [ "$j" = "$fichier" ]; then ok=1; fi
				done
				
				if [ $ok -eq 1 ]; then
					
					((traitement++));
					
					if [ $traitement -eq 1 ]; then
						dirtmp=`mktemp -d /tmp/albumsSync.XXXXXX`
						err $? "Création d'un répertoire temporaire de travail '$dirtmp'"
						err 0 "Création des répertoires $dirtmp/$dircible/$dirA, $dirC/, ../specialimg/" 1
						
						mkdir -p "$dirtmp/$dircible/$dirA"
						err $? "Création d'un répertoire '$dirtmp/$dircible/$dirA'"
						mkdir "$dirtmp/$dircible/$dirC"
						err $? "Création d'un répertoire '$dirtmp/$dircible/$dirC'"
						mkdir "$dirtmp/specialimg"
						err $? "Création d'un répertoire '$dirtmp/specialimg'"
					fi
					
					# on filtre le nom du répertoire pour n'accepter que [a-zA-Z0-9._-] pour piwigo.
					newfile=`echo $file | sed -e "y/ÀÂÄâäàÊËÈÉéèêëÎÏîïÔÖôöÛÜûüùŶŸŷÿ/AAAaaaEEEEeeeeIIiiOOooUUuuuYYyy/; s/[ \t]/_/g; s/[^0-9a-zA-Z_.-]//g"`
					
					if [ "$file" != "$newfile" ]; then
						cp "$file" "$dirtmp/specialimg/$newfile"
						err $? "copie image '$file' vers '$dirtmp/specialimg/$newfile'"
						fileabs="$dirtmp/specialimg/$newfile"
						filerel="$newfile"
					else
						fileabs="$file"
						filerel="$file"
					fi
					err 0 "Traitement de $filerel"
					
					a=`identify -format %w "$fileabs"`
					err $? "Info sur image [identify -format %w \"$fileabs\"]"
					b=`identify -format %h "$fileabs"`
					err $? "Info sur image [identify -format %h \"$fileabs\"]"
					
					if [ $a -gt $b ]; then
						A=$thumbnailwidth
						B=$normalwidth
						C=$hdwight
					else
						A=$thumbnailheight
						B=$normalheight
						C=$hdheight
					fi
					
					resize $A "$fileabs" "$dirtmp/$dircible/$dirA/TN-$filerel"
					resize $B "$fileabs" "$dirtmp/$dircible/$filerel"
					resize $C "$fileabs" "$dirtmp/$dircible/$dirC/$filerel"
				fi		
			fi
		done
		
		if [ $traitement -gt 0 ]; then
			
			cd $dirtmp
			
			if [ $xcompress -eq 1 ]; then
				bzip2 $dircible.tar
			fi
			
			if [ "$transfertmode" = "ssh" ]; then
				transfertSSH "$dircible" "$dirtmp"
			elif [ "$transfertmode" = "ssh" ]; then
				transfertLocal "$dirtmp/$dircible" "$cheminpiwigo"
			else
				err $? "transfertmode non conforme '$transfertmode'"
			fi
			
			err 0 "Fin de la connexion. Synchronisation de la galerie" 1
			
			# on lance la synchro
			navigateur="Mozilla/5.0 (Windows; U; Windows NT 5.1; fr; rv:1.9.0.1) Gecko/2008070208 Firefox/3.6.10"
			
			curl -s -A "$navigateur" -c cookies1 http://$serverpiwigo/ -o response1.html
			err $? "Requête http 'http://$serverpiwigo/'"
			
			curl -s -A "$navigateur" -b cookies1 -c cookies2 -d "login=Valider&username=$loginpiwigo&password=$passpiwigo&remember_me=1&redirect=" http://$serverpiwigo/identification.php -o response2.html
			err $? "Requête http 'http://$serverpiwigo/identification.php'"
			
			http="http://$serverpiwigo/admin.php?page=site_update&site=1"
			curl -s -A "$navigateur" -b  cookies2 -d "sync=files&display_info=1&add_to_caddie=1&privacy_level=0&sync_meta=&simulate=0&subcats-included=1&submit=" "$http" -o response3.html
			err $? "Requête http '$http'"
			
			if [ $debug -eq 0 ]; then 
				err 0 "Supression des fichiers temporaires"
				rm -rf $dirtmp;
			fi
		else
			err 1 "Aucune image à traiter pour '$album' []"
		fi
	else
		err 1 "'$1' n'est pas un répertoire []"
	fi
	
	/usr/sbin/logrotate --state "$scripthome/logrotate.status" "$scripthome/logrotate.cfg"
	
	exit 0
}

main "$*"
