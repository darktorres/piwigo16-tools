//
// File: PanelSaisieRepertoire.h
// Created by: Éric Laly <elaly@free.fr>
// Created on: Tue Oct 24 18:50:08 2006
//

#ifndef _PANELSAISIEREPERTOIRE_H_
#define _PANELSAISIEREPERTOIRE_H_
#include <wx/wx.h>

class PanelSaisieRepertoire:public wxPanel
{
	public:
		PanelSaisieRepertoire(wxString label, wxString chemin, bool choixpossible, wxWindow* parent, int id);
		 ~PanelSaisieRepertoire();
        wxString GetRepertoire();

	protected:

    private:
        wxStaticText* label_repertoire;
        wxTextCtrl* text_ctrl_repertoire;
        wxButton* button_choix_repertoire;

        wxBoxSizer* sizer_panel_saisie_repertoire;
    
        void on_click_button_choix_repertoire(wxCommandEvent& event);
	
};


#endif	//_PANELSAISIEREPERTOIRE_H_
