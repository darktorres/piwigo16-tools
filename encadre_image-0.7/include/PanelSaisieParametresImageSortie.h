//
// File: PanelSaisieParametresImageSortie.h
// Created by: Éric Laly <elaly@free.fr>
// Created on: Tue Oct 24 20:42:55 2006
//

#ifndef _PANELSAISIEPARAMETRESIMAGESORTIE_H_
#define _PANELSAISIEPARAMETRESIMAGESORTIE_H_
#include <wx/wx.h>
#include "PanelSaisieSlider.h"


class PanelSaisieParametresImageSortie:public wxPanel
{
	public:
		PanelSaisieParametresImageSortie(wxString label,bool redimensionnement, wxString prefixe, bool modifprefixeposssible, 
                                                                                                wxString chemin, bool choixcheminpossible, wxWindow* parent, int id);
		 ~PanelSaisieParametresImageSortie();
        wxString GetNomSortie();
        wxString GetRepertoireDestination();
        wxString GetPrefixeFichier();
        int GetQualiteEnregistrement();
        int GetTailleRedimensionement();
	protected:
    
    private:
    wxStaticBox* sizer_panel_saisie_parametres_image_sortie_staticbox;    
    wxStaticBoxSizer* sizer_panel_saisie_parametres_image_sortie;
    wxStaticText* label_nom_sr;;
    wxTextCtrl* text_ctrl_nom_sous_repertoire;
    wxStaticText* prefixe_fichier;
    wxTextCtrl* text_ctrl_prefixe_fichier;
    PanelSaisieSlider* panel_saisie_qualite_enregistrement;
    wxCheckBox* checkbox_redimensionnement;
    PanelSaisieSlider* panel_saisie_taille_redimensionnement;

    void on_click_checkbox_redimensionnement(wxCommandEvent& event);
};


#endif	//_PANELSAISIEPARAMETRESIMAGESORTIE_H_
