{3D Button Creator}
{}
{This program takes the clipboard contents (as long as it's a PICT)}
{and makes it into a 3D button.  Option at startup uses default settings,}
{otherwise a dialog box pops up with settings for that button.}
{}
{Basically, all this program does is save the time it takes to tweak}
{your button in Photoshop.  It is a single use application, and by no means}
{perfect or complete (it only does one style button).  It will be useful}
{for specific interface design, in particular multimedia.}
{©1995 Madison Charlton}

program Main;
	uses
		QDOffscreen, Picker;
	type
		QuadBool = record
				top, left, bottom, right: Boolean;
			end;
		BevelButton = record
				lightdark: QuadBool;
				lightsource: integer; {4 = top left, 5 = top right, 6 = bottom left, 7 = bottom right}
				punchin: integer; {9 = in, 10 = out}
				howbig: rect; {bounds}
				dddtitle: Boolean;
				title: Str255;
				titleFont: Integer;
				titleSize: Integer;
				beveling: integer; {how many pixels of beveling to apply}
				lightColor: RGBColor; {light shading color}
				darkColor: RGBColor; {dark shading color}
				titleColor: RGBColor; {button title color}
				titleShadow: RGBColor; {button title shadow color}
			end;
	const
		kCopyMode = 0; {CopyBits mode for beveling transfer}
	var
		ourButton: BevelButton;
		myPICT, newPICT: PicHandle;
		myButtonWorld, myPatternWorld: GWorldPtr;
		itemHit: Integer;

	procedure HandleError (strerr: Str255); {will handle errors in the future, I don't care about interface right now.}
	begin
		ExitToShell;
	end;

	procedure CheckInterface; {checks for color quickdraw}
		var
			theWorld: SysEnvRec;
	begin
		if SysEnvirons(1, theWorld) <> noErr then
			HandleError('System version too early.  Please upgrade.');
		if not theWorld.hasColorQD then
			HandleError('Color QuickDraw is required to use this program but is not availible on this Macintosh.');
	end;

	function GetTheClip: PicHandle; {returns the clipboard as a picture; error if clip empty or no PICT}
		var
			clipHandle: Handle;
			length, offset: LongInt;
	begin
		clipHandle := NewHandle(0);
		length := GetScrap(clipHandle, 'PICT', offset);
		if length < 0 then
			HandleError('The clipboard is empty or does not contain a PICT.');
		GetTheClip := PicHandle(clipHandle);
		ourButton.howBig := PicHandle(clipHandle)^^.picFrame;
	end;

	procedure InitOffscreen; {initializes the offscreen graphics world}
		var
			myErr: QDErr;
			opmh1, opmh2: PixMapHandle;
			good: Boolean;
	begin
		myErr := NewGWorld(myPatternWorld, 0, myPICT^^.picFrame, nil, nil, []);
		if (myPatternWorld = nil) or (myErr <> noErr) then
			HandleError('Error on NewGWorld 1.  Try increasing application memory.');
		SetGWorld(myPatternWorld, nil);
		opmh1 := GetGWorldPixMap(myPatternWorld);
		good := LockPixels(opmh1);
		if not good then
			HandleError('Unable to lock pixels 1. ');
		EraseRect(myPatternWorld^.portRect);
		myErr := NewGWorld(myButtonWorld, 0, myPICT^^.picFrame, nil, nil, []);
		if (myButtonWorld = nil) or (myErr <> noErr) then
			HandleError('Error on NewGWorld 2.  Try increasing application memory.');
		SetGWorld(myButtonWorld, nil);
		opmh2 := GetGWorldPixMap(myButtonWorld);
		good := LockPixels(opmh2);
		if not good then
			HandleError('Unable to lock pixels 2. ');
		EraseRect(myButtonWorld^.portRect);
	end;

	procedure ShowOptions; {show the button options dialog}
		var
			myDialog: DialogPtr;
			itemType, i: Integer;
			itemHandle: Handle;
			itemRect: Rect;
			dialogDone: Boolean;
			stdpt: Point;
			tempColor: RGBColor;
			tempstr: str255;
			tempLong: LongInt;

		procedure rei;
		begin
			with ourButton do
				if lightsource = 4 then begin
						lightdark.top := true;
						lightdark.left := true;
						lightdark.bottom := false;
						lightdark.right := false;
					end
				else if lightsource = 5 then begin
						lightdark.top := true;
						lightdark.left := false;
						lightdark.right := true;
						lightdark.bottom := false;
					end
				else if lightsource = 6 then begin
						lightdark.top := false;
						lightdark.left := true;
						lightdark.right := false;
						lightdark.bottom := true;
					end
				else if lightsource = 7 then begin
						lightdark.top := false;
						lightdark.left := false;
						lightdark.right := true;
						lightdark.bottom := true;
					end;
		end;

		procedure StdOut (theDialog: DialogPtr);
		begin
			SetPort(theDialog);
			GetDItem(theDialog, 1, itemType, itemHandle, itemRect);
			PenSize(3, 3);
			InsetRect(itemRect, -4, -4);
			FrameRoundRect(itemRect, 16, 16);
			PenSize(1, 1);
		end;

		procedure PaintItem (itemnumber: Integer; itemcolor: RGBColor);
		begin
			GetDItem(myDialog, itemnumber, itemType, itemHandle, itemRect);
			FrameRect(itemRect);
			RGBForeColor(itemColor);
			InsetRect(itemRect, 1, 1);
			PaintRect(itemRect);
			ForeColor(blackColor);
		end;

		procedure DrawAll;
		begin
			StdOut(myDialog);
			PaintItem(15, ourButton.lightColor);
			PaintItem(16, ourButton.darkColor);
			PaintItem(20, ourButton.titleColor);
			PaintItem(26, ourButton.titleShadow);
		end;

	begin
		stdpt.h := 50;
		stdpt.v := 50;
		myDialog := GetNewDialog(128, nil, WindowPtr(-1));
		ShowWindow(myDialog);
		GetDItem(myDialog, 12, itemType, itemHandle, itemRect);
		SetIText(itemHandle, '3');
		GetDItem(myDialog, 23, itemType, itemHandle, itemRect);
		SetIText(itemHandle, 'Chicago');
		GetDItem(myDialog, 25, itemType, itemHandle, itemRect);
		SetItext(itemHandle, '12');
		GetDItem(myDialog, 10, itemType, itemHandle, itemRect);
		SetCtlValue(ControlHandle(itemHandle), 1);
		GetDItem(myDialog, 4, itemType, itemHandle, itemRect);
		SetCtlValue(ControlHandle(itemHandle), 1);
		GetDItem(myDialog, 21, itemType, itemHandle, itemRect);
		SetCtlValue(ControlHandle(itemHandle), 1);
		DrawAll;
		dialogDone := false;
		repeat
			ModalDialog(nil, itemHit);
			case itemHit of
				1: {OK Button}
					dialogDone := true;
				2: {Cancel Button}
					dialogDone := true;
				4, 5, 6, 7:  begin
						for i := 4 to 7 do begin
								GetDItem(myDialog, i, itemType, itemHandle, itemRect);
								SetCtlValue(ControlHandle(itemHandle), 0);
							end;
						GetDItem(myDialog, itemHit, itemType, itemHandle, itemRect);
						SetCtlValue(ControlHandle(itemHandle), 1);
						ourbutton.lightsource := itemHit;
					end;
				9, 10:  begin
						for i := 9 to 10 do begin
								GetDItem(myDialog, i, itemType, itemHandle, itemRect);
								SetCtlValue(ControlHandle(itemHandle), 0);
							end;
						GetDItem(myDialog, itemHit, itemType, itemHandle, itemRect);
						SetCtlValue(ControlHandle(itemHandle), 1);
						ourButton.punchin := itemHit;
					end;
				21:  begin
						GetDItem(myDialog, itemHit, itemType, itemHandle, itemRect);
						if GetCtlValue(ControlHandle(itemHandle)) = 1 then begin
								SetCtlValue(ControlHandle(itemHandle), 0);
								ourbutton.dddtitle := false;
							end
						else begin
								SetCtlValue(ControlHandle(itemHandle), 1);
								ourbutton.dddtitle := true;
							end;
					end;
				15:  begin
						if GetColor(stdpt, 'Please choose a light color:', ourButton.lightColor, tempColor) then
							ourButton.lightColor := tempColor;
						DrawAll;
					end;
				16:  begin
						if GetColor(stdpt, 'Please choose a dark color:', ourButton.darkColor, tempColor) then
							ourButton.darkColor := tempColor;
						DrawAll;
					end;
				20:  begin
						if GetColor(stdpt, 'Please choose a text color:', ourButton.titleColor, tempColor) then
							ourButton.titleColor := tempColor;
						DrawAll;
					end;
				26:  begin
						if GetColor(stdpt, 'Please choose a text shadow color:', ourButton.titleShadow, tempColor) then
							ourButton.titleShadow := tempColor;
						DrawAll;
					end;
			end;
		until dialogDone;
		rei;
		GetDItem(myDialog, 18, itemType, itemHandle, itemRect);
		GetIText(itemHandle, ourButton.title);
		GetDItem(myDialog, 12, itemType, itemHandle, itemRect);
		GetIText(itemHandle, tempstr);
		StringToNum(tempstr, tempLong);
		ourButton.beveling := tempLong;
		GetDItem(myDialog, 23, itemType, itemHandle, itemRect);
		GetIText(itemHandle, tempstr);
		GetFNum(tempStr, ourButton.titleFont);
		if ourButton.titleFont < 0 then
			GetFNum('Chicago', ourButton.titleFont);
		GetDItem(myDialog, 25, itemType, itemHandle, itemRect);
		GetIText(itemHandle, tempstr);
		StringToNum(tempstr, tempLong);
		ourButton.titleSize := tempLong;
		HideWindow(myDialog);
	end;

	procedure MakeButton; {do our 3D button magic}
		var
			bevRgn: RgnHandle;
			strdraw, strwide: Point;

		procedure BevelRgn (btnrect: Rect; rgnbevel: Integer; var myrgn: RgnHandle);
			var
				rc: Integer;
				rgnrect: Rect;
		begin
			myrgn := NewRgn;
			if rgnbevel = 0 then
				Exit(BevelRgn);
			rgnrect := btnrect;
			OpenRgn;
			for rc := 1 to rgnbevel do begin
					if ourButton.lightdark.top then begin
							MoveTo(rgnrect.top, rgnrect.left);
							LineTo(rgnrect.top, rgnrect.right);
						end;
					if ourButton.lightdark.left then begin
							MoveTo(rgnrect.top + 1, rgnrect.left);
							LineTo(rgnrect.bottom - 1, rgnrect.left);
						end;
					if ourButton.lightdark.bottom then begin
							MoveTo(rgnrect.bottom, rgnrect.left);
							LineTo(rgnrect.bottom, rgnrect.right);
						end;
					if ourButton.lightdark.right then begin
							MoveTo(rgnrect.top + 1, rgnrect.right);
							LineTo(rgnrect.bottom - 1, rgnrect.right);
						end;
					InsetRect(rgnrect, 1, 1);
				end;
			CloseRgn(myrgn);
		end;

	begin
		SetGWorld(myPatternWorld, nil);
		DrawPicture(myPICT, myPatternWorld^.portRect);
		SetGWorld(myButtonWorld, nil);
		if ourButton.punchin = 9 then begin
				ourButton.lightdark.top := not ourButton.lightdark.top;
				ourButton.lightdark.left := not ourButton.lightdark.left;
				ourButton.lightdark.bottom := not ourButton.lightdark.bottom;
				ourButton.lightdark.right := not ourButton.lightdark.right;
			end;
		RGBForeColor(ourButton.lightColor);
		BevelRgn(ourButton.howbig, ourButton.beveling, bevRgn);
		PaintRgn(bevRgn);
		ourButton.lightdark.top := not ourButton.lightdark.top;
		ourButton.lightdark.left := not ourButton.lightdark.left;
		ourButton.lightdark.bottom := not ourButton.lightdark.bottom;
		ourButton.lightdark.right := not ourButton.lightdark.right;
		RGBForeColor(ourButton.darkColor);
		BevelRgn(ourButton.howbig, ourButton.beveling, bevRgn);
		PaintRgn(bevRgn);
		CopyBits(GrafPtr(myPatternWorld)^.portBits, GrafPtr(myButtonWorld)^.portBits, myPatternWorld^.portRect, myButtonWorld^.portRect, kCopyMode, nil);
		TextSize(ourButton.titleSize);
		TextFont(ourButton.titleFont);
		strdraw.h := myPatternWorld^.portRect.bottom div 2;
		strdraw.v := myPatternWorld^.portRect.right div 2;
		strdraw.h := strdraw.h - StringWidth(ourButton.title) div 2;
		strwide := strdraw;
		if ourButton.lightsource = 4 then begin
				strwide.h := strwide.h + 1;
				strwide.v := strwide.v + 1;
			end
		else if ourButton.lightsource = 5 then begin
				strwide.h := strwide.h + 1;
				strwide.v := strwide.v - 1;
			end
		else if ourButton.lightsource = 6 then begin
				strwide.h := strwide.h - 1;
				strwide.v := strwide.v + 1;
			end
		else if ourButton.lightsource = 7 then begin
				strwide.h := strwide.h - 1;
				strwide.v := strwide.v - 1;
			end;
		RGBForeColor(ourButton.titleShadow);
		MoveTo(strwide.h, strwide.v);
		if ourButton.dddtitle then
			DrawString(ourButton.title);
		RGBForeColor(ourButton.titleColor);
		MoveTo(strdraw.h, strdraw.v);
		DrawString(ourButton.title);
		SetGWorld(myPatternWorld, nil);
		newPict := PicHandle(NewHandle(SizeOf(Picture)));
		newPICT := OpenPicture(myPatternWorld^.portRect);
		CopyBits(GrafPtr(myButtonWorld)^.portBits, GrafPtr(myPatternWorld)^.portBits, myButtonWorld^.portRect, myPatternWorld^.portRect, 0, nil);
		ClosePicture;
		if ZeroScrap = noErr then begin
				HLock(Handle(newPICT));
				if PutScrap(GetHandleSize(Handle(newPICT)), 'PICT', Handle(newPICT)^) <> noErr then
					HandleError('The picture could not be copied because an error occured.');
				HUnLock(Handle(newPICT));
			end
		else
			HandleError('The scrap could not be emptied because an error occured.');
	end;

	procedure SetDefaults;
	begin
		with ourButton do begin
				lightdark.top := true;
				lightdark.left := true;
				lightdark.bottom := false;
				lightdark.right := false;
				lightsource := 4;
				punchin := 10;
{howbig in GetTheClip}
				dddtitle := true;
				title := '';
				GetFNum('Chicago', titlefont);
				titleSize := 12;
				beveling := 3;
				lightColor.red := 8192;
				lightColor.green := 8192;
				lightColor.blue := 8192;
				darkColor.red := 24576;
				darkColor.green := 24576;
				darkColor.blue := 24576;
				titleColor.red := 0;
				titleColor.green := 0;
				titleColor.blue := 0;
				titleShadow.red := 32767;
				titleShadow.green := 32767;
				titleShadow.blue := 32767;
			end;
	end;

begin
	CheckInterface;
	myPICT := GetTheClip;
	ShowOptions;
	InitOffscreen;
	if itemHit = OK then
		MakeButton;
end.