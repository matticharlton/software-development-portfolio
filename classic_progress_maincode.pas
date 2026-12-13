unit MainCode;

interface
	uses
		HyperXCMD;

	function hasColor: Boolean;
	function GetArrowCursor: Cursor;
	function ValidateNum (numStr: Str255): Boolean;
	function GetScreenBits: rect;
	procedure HandleMouse (paramPtr: XCMDPtr; theWindow: WindowPtr; theEvent: eventRecord);
	procedure HandleSetProp (paramPtr: XCMDPtr; theWindow: WindowPtr; theEvent: eventRecord);
	procedure HandleGetProp (paramPtr: XCMDPtr; theWindow: WindowPtr; theEvent: eventRecord);
	procedure DrawPercent (theRect: Rect; Percentage: Integer; theWindow: WindowPtr);

implementation

	function hasColor: Boolean;
		var
			theWorld: SysEnvRec;
			Temperr: OSErr;
	begin
		Temperr := SysEnvirons(1, theWorld);
		hasColor := theWorld.hasColorQD;
	end;

	function GetArrowCursor: Cursor;
		type
			longWordPtr = ^LongInt;
		var
			arrowPtr: CursPtr;
			myLongWordPtr: LongWordPtr;
	begin
		myLongWordPtr := LongWordPtr($904);
		myLongWordPtr := LongWordPtr(myLongWordPtr^);
		arrowPtr := CursPtr(myLongWordPtr^ - 108);
		GetArrowCursor := arrowPtr^;
	end;

	function ValidateNum (numStr: Str255): Boolean;
		var
			x: Integer;
	begin
		for x := 1 to length(numStr) do begin
				if (numStr[x] <> '1') and (numStr[x] <> '2') and (numStr[x] <> '3') and (numStr[x] <> '4') and (numStr[x] <> '5') and (numStr[x] <> '6') and (numStr[x] <> '7') and (numStr[x] <> '8') and (numStr[x] <> '9') and (numStr[x] <> '0') then begin
						ValidateNum := false;
						exit(ValidateNum);
					end;
				ValidateNum := true;
			end;
	end;

	function GetScreenBits: rect;
		type
			LongWordPtr = ^LongInt;
			BitMapPtr = ^BitMap;
		var
			myLongWordPtr: LongWordPtr;
			screenBitsPtr: BitMapPtr;
	begin
		myLongWordPtr := LongWordPtr($904);
		myLongWordPtr := LongWordPtr(myLongWordPtr^);
		screenBitsPtr := BitMapPtr(myLongWordPtr^ - 122);
		GetScreenBits := screenBitsPtr^.bounds;
	end;

	procedure HandleMouse (paramPtr: XCMDPtr; theWindow: WindowPtr; theEvent: eventRecord);
		var
			thePart: Integer;
	begin
		thePart := FindWindow(theEvent.where, theWindow);
		if thePart = inDrag then
			DragWindow(theWindow, theEvent.where, GetScreenBits)
		else if thePart = inGoAway then
			paramPtr^.passFlag := TrackGoAway(theWindow, theEvent.where)
		else if thePart = inContent then
			SelectWindow(theWindow);
	end;

	procedure HandleSetProp (paramPtr: XCMDPtr; theWindow: WindowPtr; theEvent: eventRecord);
		var
			propString, whatSet: Str255;
			itemType, whatSetInt: Integer;
			theInfo: XWEventInfoPtr;
			itemHandle: Handle;
			itemRect: Rect;
	begin
		theInfo := XWEventInfoPtr(paramPtr^.params[1]);
		propString := StringPtr(theInfo^.eventParams[1])^;
		ZeroToPas(paramPtr, Handle(theInfo^.eventParams[2])^, whatSet);
		if StringEqual(paramPtr, propString, 'name') then
			SetWTitle(theWindow, whatSet)
		else if StringEqual(paramPtr, propString, 'prompt') then begin
				GetDItem(theWindow, 1, itemType, itemHandle, itemRect);
				SetIText(itemHandle, whatSet);
				DrawDialog(theWindow);
			end
		else if StringEqual(paramPtr, propString, 'progress') then begin
				if ValidateNum(whatSet) then begin
						WhatSetInt := StrToNum(paramPtr, whatSet);
						GetDItem(theWindow, 2, itemType, itemHandle, itemRect);
						DrawPercent(itemRect, whatSetInt, theWindow);
					end;
			end
		else if StringEqual(paramPtr, propString, 'loc') then
			paramPtr^.passFlag := true
		else if StringEqual(paramPtr, propString, 'visible') then
			paramPtr^.passFlag := true;
	end;

	procedure HandleGetProp (paramPtr: XCMDPtr; theWindow: WindowPtr; theEvent: eventRecord);
		var
			propString, whatGet: Str255;
			itemType, whatSetInt: Integer;
			theInfo: XWEventInfoPtr;
			itemHandle: Handle;
			itemRect: Rect;
	begin
		theInfo := XWEventInfoPtr(paramPtr^.params[1]);
		propString := StringPtr(theInfo^.eventParams[1])^;
		if StringEqual(paramPtr, propString, 'name') then
			GetWTitle(theWindow, whatGet)
		else if StringEqual(paramPtr, propString, 'prompt') then begin
				GetDItem(theWindow, 1, itemType, itemHandle, itemRect);
				GetIText(itemHandle, whatGet);
			end
		else if StringEqual(paramPtr, propString, 'progress') then begin
				NumToStr(paramPtr, GetWRefCon(theWindow), whatGet);
			end
		else if StringEqual(paramPtr, propString, 'loc') then
			paramPtr^.passFlag := true
		else if StringEqual(paramPtr, propString, 'visible') then
			paramPtr^.passFlag := true;
		theInfo^.eventResult := PasToZero(paramPtr, whatGet);
	end;

	procedure DrawPercent (theRect: Rect; percentage: Integer; theWindow: WindowPtr);
		var
			eachPercent: Integer;
			barRect, blankRect: rect;
			barColor, blankColor, saveColor: RGBColor;
			drawing: Integer;
	begin
		FrameRect(theRect);
		blankRect := theRect;
		InsetRect(blankRect, 1, 1);
		barRect := blankRect;
		barRect.right := barRect.left + round((theRect.right - theRect.left) * (percentage / 100.0));
		blankRect.left := barRect.right;
		if barRect.right >= theRect.right then
			barRect.right := theRect.right - 1;
		if percentage > GetWRefCon(theWindow) then begin
				barRect.left := barRect.left + round((theRect.right - theRect.left) * (getWRefCon(theWindow) / 100.0));
				drawing := 6;
			end
		else if percentage < GetWRefCon(theWindow) then begin
				blankRect.left := barRect.right;
				blankRect.right := barRect.left + round((theRect.right - theRect.left) * (GetWRefCon(theWindow) / 100.0));
				drawing := 2;
			end
		else
			drawing := 4;
		if hasColor then begin  {color}
				if drawing > 3 then begin
						barColor.red := $4444;
						barColor.green := $4444;
						barColor.blue := $4444;
						RGBForeColor(barColor);
						PaintRect(barRect);
					end;
				if drawing < 5 then begin
						blankColor.red := $CCCC;
						blankColor.green := $CCCC;
						blankColor.blue := $FFFF;
						GetBackColor(saveColor);
						RGBBackColor(blankColor);
						EraseRect(blankRect);
						RGBBackColor(saveColor);
					end;
			end
		else begin {b&w}
				FrameRect(theRect);
				EraseRect(blankRect);
				PaintRect(barRect);
			end;
		ForeColor(33);
		SetWRefCon(theWindow, percentage);
	end;

end.