unit dummyUnit;

interface
	uses
		HyperXCMD, MainCode;

	procedure Main (paramPtr: XCMDPtr);

implementation

	procedure Main (paramPtr: XCMDPtr);
		var
			myTitle, myString, myPString, myBoolStr, myDLOG: Str255;
			resID, DLOGid: Integer;
			wantFloat: Boolean;
			myWindow: WindowPtr;
			myEvent: EventRecord;
			longyP: LongInt;

		procedure Croak (theMsg: Str255);
		begin
			paramPtr^.returnValue := PasToZero(paramPtr, CONCAT('Error: ', theMsg));
			Exit(Main);
		end;

		procedure SetItemText (theText: Str255);
			var
				itemType: Integer;
				itemHandle: Handle;
				itemRect: Rect;
		begin
			GetDItem(myWindow, 1, itemType, itemHandle, itemRect);
			SetIText(itemHandle, theText);
		end;

		function GetItemRect: Rect;
			var
				itemType: Integer;
				itemHandle: Handle;
				itemRect: Rect;
		begin
			GetDItem(myWindow, 2, itemType, itemHandle, itemRect);
			GetItemRect := itemRect;
		end;

	begin
		if paramPtr^.paramCount >= 0 then begin
				if (paramPtr^.paramCount <> 5) and (paramPtr^.paramCount <> 1) then
					Croak('Incorrect number of parameters.')
				else if paramPtr^.paramCount = 1 then begin {standard help system}
						ZeroToPas(paramPtr, paramPtr^.params[1]^, myTitle);
						if StringEqual(paramPtr, myTitle, '?') then
							myString := 'Syntax: Progress <dialog id>, <window name>, <prompt>, <percentage>, <floating boolean>'
						else if StringEqual(paramPtr, myTitle, '!') then
							myString := 'Progress XCMD ©1995 Madison Charlton. All Rights Reserved.'
						else
							myString := 'Error: Incorrect number of parameters.';
						paramPtr^.returnValue := PasToZero(paramPtr, myString);
						Exit(Main);
					end;
				ZeroToPas(paramPtr, paramPtr^.params[1]^, myDLOG);
				ZeroToPas(paramPtr, paramPtr^.params[2]^, myTitle);
				ZeroToPas(paramPtr, paramPtr^.params[3]^, myString);
				ZeroToPas(paramPtr, paramPtr^.params[4]^, myPString);
				ZeroToPas(paramPtr, paramPtr^.params[5]^, myBoolStr);
				if not ValidateNum(myDLOG) then
					Croak('Invalid number for dialog ID.');
				DLOGid := StrToNum(paramPtr, myDLOG);
				if GetResource('DLOG', DLOGid) = nil then
					Croak('No dialog resource by that ID.');
				if not ValidateNum(myPString) then
					Croak('Invalid number for progress percentage.');
				longyP := StrToNum(paramPtr, myPString);
				if longyP > 100 then
					Croak('Progress percentage must be between 0 and 100.');
				if StringEqual(paramPtr, myBoolStr, 'false') then
					wantFloat := false
				else
					wantFloat := true;
				myWindow := GetNewXWindow(paramPtr, 'DLOG', DLOGid, hasColor, wantFloat);
				if myWindow = nil then
					Croak('No dialog resource by that ID.');
				SetWTitle(myWindow, myTitle);
				ShowWindow(myWindow);
				SetPort(myWindow);
				SetItemText(myString);
				DrawPercent(GetItemRect, longyP, myWindow);
				paramPtr^.returnValue := PasToZero(paramPtr, '');
			end
		else begin
				with XWEventInfoPtr(paramPtr^.params[1])^ do begin
						myEvent := Event;
						myWindow := eventWindow;
					end;
				SetPort(myWindow);
				if myEvent.what = mouseDown then
					HandleMouse(paramPtr, myWindow, myEvent)
				else if myEvent.what = xCloseEvt then
					paramPtr^.passFlag := true
				else if myEvent.what = xSetPropEvt then
					HandleSetProp(paramPtr, myWindow, myEvent)
				else if myEvent.what = xGetPropEvt then
					HandleGetProp(paramPtr, myWindow, myEvent)
				else if myEvent.what = xCursorWithin then
					SetCursor(GetArrowCursor)
				else if myEvent.what = updateEvt then begin
						BeginUpdate(myWindow);
						DrawDialog(myWindow);
						DrawPercent(GetItemRect, GetWRefCon(myWindow), myWindow);
						EndUpdate(myWindow);
					end;
			end;
	end;
end.