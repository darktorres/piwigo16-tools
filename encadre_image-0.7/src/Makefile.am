## Process this file with automake to produce Makefile.in

## Created by Anjuta - will be overwritten
## If you don't want it to overwrite it,
## 	Please disable it in the Anjuta project configuration

INCLUDES =\
	 -I../include

AM_CXXFLAGS =\
	`Magick++-config --cxxflags --cppflags` `wx-config --cxxflags --cppflags `\
	 -Wall\
	 -g

bin_PROGRAMS = encadre_image

encadre_image_SOURCES = \
	main.cc\
	wxEncadreImageApp.cc\
	FramePrincipal.cpp\
	PanelSaisieSlider.cc\
	PanelSaisieParametresSignature.cc\
	PanelSaisieParametresCadre.cc\
	PanelCadres.cc\
	Encadreur.cc\
	PanelParametresSortie.cc\
	PanelChoixImages.cc\
	PanelSaisieRepertoire.cc\
	PanelSaisieParametresImageSortie.cc\
	PanelAbout.cc\
	PanelResultat.cc\
	ThreadTraitement.cc

encadre_image_LDFLAGS = \
	`Magick++-config --ldflags --libs` `wx-config  --libs `

encadre_image_LDADD = 

