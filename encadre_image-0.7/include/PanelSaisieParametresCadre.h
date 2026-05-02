//
// File: PanelSaisieParametresCadre.h
// Created by: Éric Laly <elaly@free.fr>
// Created on: Mon Oct 16 17:38:13 2006
//

#ifndef _SIZERSAISIEPARAMETRESCADRE_H_
#define _SIZERSAISIEPARAMETRESCADRE_H_

#include <wx/wx.h>
#include <wx/colordlg.h>

#include "PanelSaisieSlider.h"

class PanelSaisieParametresCadre:public wxPanel
{
	public:
		PanelSaisieParametresCadre(wxWindow* parent,int id,wxString nomcadre,wxColor couleurbouton);
		 ~PanelSaisieParametresCadre();
        double GetPourcentage();	
        wxColor GetCouleur();
        bool GetCouleurAuto();
    
	protected:

    private:
        wxStaticBoxSizer* sizer_parametres_cadre;    
        PanelSaisieSlider* panel_saisie_pourcentage_cadre;
    
        wxStaticBox* sizer_parametres_cadre_staticbox;
        wxStaticBox* sizer_couleur_cadre_staticbox;
        wxButton* button_couleur_cadre;
        wxCheckBox* checkbox_couleur_auto;

        void on_click_button_couleur_cadre(wxCommandEvent& event);
	
};


#endif	//_SIZERSAISIEPARAMETRESCADRE_H_
