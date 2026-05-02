//
// File: PanelSaisieSlider.h
// Created by: Éric Laly <elaly@free.fr>
// Created on: Sun Oct 15 19:31:56 2006
//

#ifndef _PANELSAISIESLIDER_H_
#define _PANELSAISIESLIDER_H_

#include <wx/wx.h>
#include <wx/spinbutt.h>
class PanelSaisieSlider:public wxPanel
{
	public:
		PanelSaisieSlider(wxWindow* parent,int id,wxString label,float minslider,float maxslider, float valeurslider, int nombredecimales);
		 ~PanelSaisieSlider();
        int GetValeurEntiere();
        double GetValeurReelle();
	
	protected:

    private:
        wxBoxSizer* sizer;
        wxStaticText* label_valeur;
        wxSlider* slider_valeur;
        wxTextCtrl* text_ctrl;
        wxSpinButton* spin_button_reglage_fin;
    
        int nombre_decimales;
        int min,max,valeur;

        void AfficheValeurSlider();
        void  OnSpinButtonUpReglageFin(wxCommandEvent& event);
        void  OnSpinButtonDownReglageFin(wxCommandEvent& event);

};

#endif	//_PANELSAISIESLIDER_H_
