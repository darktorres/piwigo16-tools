//
// File: wxEncadreImageApp.cc
// Created by: Éric Laly <elaly@free.fr>
// Created on: Thu Aug  3 15:35:11 2006
//

#include "wxEncadreImageApp.h"
#include <iostream>

bool wxEncadreImageApp::OnInit()
{
//	wxInitAllImageHandlers();
	gui= new FramePrincipal(0, -1, wxT(""));
	SetTopWindow(gui);
	gui->Show();
	return true;	
}
