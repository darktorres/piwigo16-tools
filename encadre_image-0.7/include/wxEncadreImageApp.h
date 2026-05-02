//
// File: wxEncadreImageApp.h
// Created by: Éric Laly <elaly@free.fr>
// Created on: Thu Aug  3 15:35:11 2006
//

#ifndef _WXENCADREIMAGEAPP_H_
#define _WXENCADREIMAGEAPP_H_

#include <wx/wx.h>
#include "FramePrincipal.h"

class wxEncadreImageApp : public wxApp
{
	public:
    	bool OnInit();
	private:
	    FramePrincipal* gui;
};

#endif	//_WXENCADREIMAGEAPP_H_
