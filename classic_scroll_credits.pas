unit DummyUnit;

interface
	uses
		HyperXCMD, HyperUtilities;

	procedure Main (paramPtr: XCMDPtr);

implementation

	procedure Main;
		var
			allPurpose: Str255;
			myDLOG, myTEXT, myJust, myDelay, myScrV, myScrH: Integer;

		procedure Croak (theMsg: Str255);
		begin
			paramPtr^.returnValue := PasToZero(paramPtr, CONCAT('Error: ', theMsg));
			Exit(Main);
		end;

		procedure ShowCredits (DlogID, TextID, theJust, btDelay, ScrollRate, ScrollRate2: Integer);
			var
				myDialog: DialogPtr;
				textRect: Rect;
				stylRes: StScrpHandle;
				textRes: Handle;
				theText: TEHandle;
				tix: LongInt;
				dummyRec: EventRecord;
		begin
			SetCursor(GetArrowCursor);
			myDialog := GetNewDialog(DlogID, nil, WindowPtr(-1));
			if myDialog = nil then
				Croak('No DLOG resource by that ID.'); {'That dialog does not exist.'}
			SetPort(myDialog);
			textRect := myDialog^.portRect;
			theText := TEStylNew(textRect, textRect);
			textRes := GetResource('TEXT', TextID);
			if textRes = nil then
				Croak('No TEXT resource by that ID.');
			HLock(textRes);
			stylRes := StScrpHandle(Get1Resource('styl', TextID));
			TEStylInsert(textRes^, SizeResource(textRes), stylRes, theText);
			TESetJust(theJust, theText);
			HUnlock(textRes);
			ShowWindow(myDialog);
			DrawDialog(myDialog);
			TEUpdate(textRect, theText);
			while not OSEventAvail(2, dummyRec) do begin
					TEScroll(ScrollRate2, ScrollRate, theText);
					if btDelay > 0 then
						Delay(btDelay, tix);
				end;
			HideWindow(myDialog);
		end;
{Syntax:}
{ShowCredits <DLOG ID>,<TEXT ID>,<justification>,<scroll delay>,<horizontal scroll rate>[,<vertical scroll rate>]}
{Prog. Note: <justification>:  -1 = right, 0 = left, 1 = center}
{Maximum delay value: 20}
	begin
		if paramPtr^.paramCount = 1 then begin {standard syntax & copyright report}
				ZeroToPas(paramPtr, paramPtr^.params[1]^, allPurpose);
				if StringEqual(paramPtr, allPurpose, '?') then
					allPurpose := 'Syntax: ShowCredits <DLOG ID>,<TEXT ID>[[[[,<justification>],<scroll delay>],<vertical scroll rate>],<horizontal scroll rate>]'
				else if StringEqual(paramPtr, allPurpose, '!') then
					allPurpose := 'ShowCredits XCMD Copyright ©1995 Madison Charlton'
				else
					allPurpose := 'Error: Incorrect number of parameters.';
				paramPtr^.returnValue := PasToZero(paramPtr, allPurpose);
			end
		else if (paramPtr^.paramCount in [2..6]) then begin {main segment}
				ZeroToPas(paramPtr, paramPtr^.params[1]^, allPurpose);
				if not ValidateNum(allPurpose) then
					Croak('Invalid number for DLOG ID.');
				myDLOG := StrToNum(paramPtr, allPurpose);
				ZeroToPas(paramPtr, paramPtr^.params[2]^, allPurpose);
				if not ValidateNum(allPurpose) then
					Croak('Invalid number for TEXT ID.');
				myTEXT := StrToNum(paramPtr, allPurpose);
				if paramPtr^.paramCount < 3 then
					myJust := 1
				else begin
						ZeroToPas(paramPtr, paramPtr^.params[3]^, allPurpose);
						if StringEqual(paramPtr, allPurpose, 'center') or StringEqual(paramPtr, allPurpose, 'centre') then {canadian, eh?}
							myJust := 1
						else if StringEqual(paramPtr, allPurpose, 'left') then
							myJust := 0
						else if StringEqual(paramPtr, allPurpose, 'right') then
							myJust := -1
						else
							Croak('Invalid justification.');
					end;
				if paramPtr^.paramCount < 4 then
					myDelay := 0
				else begin
						ZeroToPas(paramPtr, paramPtr^.params[4]^, allPurpose);
						if allPurpose = '' then
							myDelay := 0
						else begin
								if not ValidateNum(allPurpose) then
									Croak('Invalid number for scroll delay.');
								myDelay := StrToNum(paramPtr, allPurpose);
							end;
					end;
				if paramPtr^.paramCount < 5 then
					mySCrV := -1
				else begin
						ZeroToPas(paramPtr, paramPtr^.params[5]^, allPurpose);
						if not ValidateNum(allPurpose) then
							Croak('Invalid number for vertical scroll.');
						myScrV := StrToNum(paramPtr, allPurpose);
					end;
				if paramPtr^.paramCount < 6 then
					myScrH := 0
				else begin
						if not ValidateNum(allPurpose) then
							Croak('Invalid number for horizontal scroll.');
						myScrH := StrToNum(paramPtr, allPurpose);
					end;
				ShowCredits(myDLOG, myTEXT, myJust, myDelay, myScrV, myScrH);
			end
		else
			Croak('Incorrect number of parameters.');
	end;
end.