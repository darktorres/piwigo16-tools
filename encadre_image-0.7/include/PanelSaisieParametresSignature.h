//
// File: PanelSaisieParametresSignature.h
// Created by: Éric Laly <elaly@free.fr>
// Created on: Tue Oct 17 11:22:30 2006
//

#ifndef _PANELSAISIEPARAMETRESSIGNATURE_H_
#define _PANELSAISIEPARAMETRESSIGNATURE_H_

#include <wx/wx.h>
#include "PanelSaisieSlider.h"

class PanelSaisieParametresSignature:public wxPanel
{
	public:
		PanelSaisieParametresSignature(wxWindow* parent,int id,wxColor couleurbouton);
		 ~PanelSaisieParametresSignature();
        double GetPourcentage();	
        wxColor GetCouleur();
        wxString GetPosition();
        wxString GetSignature();
	
	protected:

    private:
        wxBoxSizer* sizer_parametres_signature;    
        PanelSaisieSlider* panel_saisie_pourcentage_fonte_signature;
    
        wxStaticBox* sizer_couleur_signature_staticbox;
        wxButton* button_couleur_signature;
        wxCheckBox* checkbox_couleur_auto;
        wxRadioBox* radio_box_position_signature;
        wxStaticText* label_texte_signature;
        wxTextCtrl* text_ctrl_texte_signature;

        void on_click_button_couleur_signature(wxCommandEvent& event);
	
};


#endif	//_PANELSAISIEPARAMETRESSIGNATURE_H_
