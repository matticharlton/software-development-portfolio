{A set of utilities for HyperCard XCMDs and XFCNs.}
{by Madison Charlton}

unit HyperUtilities;

interface

	function CommandPeriod: Boolean;                              {Did the user hit command-period?}
	function hasColor: Boolean;                                         {Is Color QuickDraw present?}
	function GetArrowCursor: Cursor;                              {Returns arrow cursor}
	function ValidateNum (numStr: Str255): Boolean;       {Is this string a valid number?}
	function ValidatePt (numStr: Str255): Boolean;          {Is this string a valid point?}
	function ValidateRect (numStr: Str255): Boolean;       {Is this string a valid rect?}
	function GetScreenBounds: rect;                                 {Screen rectangle}

implementation

	function CommandPeriod: Boolean;
		var
			cCode: Integer;
			tempEvent: EventRecord;
	begin
		CommandPeriod := false;
		if GetNextEvent(everyEvent, tempEvent) then
			with tempEvent do
				if (BitAnd(modifiers, CmdKey) <> 0) and (BitAnd(message, CharCodeMask) = 46) then
					CommandPeriod := true;
	end;

	function hasColor: Boolean;
		var
			theWorld: SysEnvRec;
	begin
		if SysEnvirons(1, theWorld) <> noErr then
			; {handle this if you want}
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
				if (numStr[x] <> '1') and (numStr[x] <> '2') and (numStr[x] <> '3') and (numStr[x] <> '4') and (numStr[x] <> '5') and (numStr[x] <> '6') and (numStr[x] <> '7') and (numStr[x] <> '8') and (numStr[x] <> '9') and (numStr[x] <> '0') and (numStr[x] <> '-') then begin
						ValidateNum := false;
						exit(ValidateNum);
					end;
				ValidateNum := true;
			end;
	end;

	function ValidatePt (numStr: Str255): Boolean;
		var
			x, cence: Integer;
	begin
		cence := 0;
		for x := 1 to length(numStr) do begin
				if (numStr[x] <> '1') and (numStr[x] <> '2') and (numStr[x] <> '3') and (numStr[x] <> '4') and (numStr[x] <> '5') and (numStr[x] <> '6') and (numStr[x] <> '7') and (numStr[x] <> '8') and (numStr[x] <> '9') and (numStr[x] <> '0') and (numStr[x] <> '-') and (numStr[x] <> ',') then begin
						ValidatePt := false;
						exit(ValidatePt);
					end;
				if numStr[x] = ',' then
					cence := cence + 1;
			end;
		if cence = 1 then
			ValidatePt := true;
	end;

	function ValidateRect (numStr: Str255): Boolean;
		var
			x, cence: Integer;
	begin
		cence := 0;
		for x := 1 to length(numStr) do begin
				if (numStr[x] <> '1') and (numStr[x] <> '2') and (numStr[x] <> '3') and (numStr[x] <> '4') and (numStr[x] <> '5') and (numStr[x] <> '6') and (numStr[x] <> '7') and (numStr[x] <> '8') and (numStr[x] <> '9') and (numStr[x] <> '0') and (numStr[x] <> '-') and (numStr[x] <> ',') then begin
						ValidateRect := false;
						exit(ValidateRect);
					end;
				if numStr[x] = ',' then
					cence := cence + 1;
			end;
		if cence = 3 then
			ValidateRect := true;
	end;

	function GetScreenBounds: rect;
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
		GetScreenBounds := screenBitsPtr^.bounds;
	end;
end.