//
// File: PanelChoixImages.h
// Created by: Éric Laly <elaly@free.fr>
// Created on: Tue Oct 24 15:58:08 2006
//

#ifndef _PANELCHOIXIMAGES_H_
#define _PANELCHOIXIMAGES_H_
#include <wx/wx.h>

class PanelChoixImages:public wxPanel
{
	public:
		PanelChoixImages(wxWindow* parent, int id);
		 ~PanelChoixImages();
        wxString GetRepertoireSource(int numero);
        wxString GetNomSousRepertoire(int numero);
        unsigned int GetNombreRepertoires();

	protected:
        wxBoxSizer* sizer_panel_choix_images;
        wxStaticText* label_repertoire;
        wxTextCtrl* text_ctrl_repertoire;
        wxButton* button_choix_repertoire;
        wxCheckBox* checkbox_parcours_recursif;
        wxBoxSizer* sizer_panel_saisie_repertoire;
    
    
    private:
        wxWindow *mon_parent;
        wxArrayString files; 
        wxArrayString repertoires,noms_sous_repertoires; 

        void on_click_button_choix_repertoire(wxCommandEvent& event);
        void on_click_checkbox_parcours_recursif(wxCommandEvent& event);

};


#endif	//_PANELCHOIXIMAGES_H_
