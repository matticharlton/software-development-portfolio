{function PrivateDLOG theID}
{put GetNewDialog ( theID , nil , pointer ( - 1 ) ) into handle}
{if handle <> nil then}
{ModalDialog nil , itemhit}
{DisposDialog handle}
{return itemhit}
{else return "Error "}
{end PrivateDLOG }
{Global data exceeds 0 byte limit (626 bytes).}

unit DummyUnit;

interface

	uses
		HyperXCmd;

	procedure Main (paramPtr: XCmdPtr);

implementation
	const
		btnOn = 1;
	var
{Dialog Stuff}
		dlogID, ditlID: INTEGER;
		dlogIDstr: Str255;
		mydlog, myditl: Handle;
		mytype: ResType;
		dlogRect: rect;
		DialogHandle: DialogTHndl;
		dlogPtr: DialogPtr;
		DummyType: ResType;
		itemHit: INTEGER;
		theItem: INTEGER;
{Little stuff}
		cardWindow: WindowPtr;
		str: Str255;
		Err: OSErr;
		arrowCurs: cursor;
	function GetDefault: INTEGER;
		var
			paramPtr: XCmdPtr;
			myDefault: BOOLEAN;
	begin
		if paramPtr^.paramCount > 1 then
			begin
				ZeroToPas(paramPtr, paramPtr^.params[2]^, str);
				myDefault := StrToBool(paramPtr, str);
				if myDefault = true then
					GetDefault := 1
				else
					GetDefault := 0;
			end;
	end;
	function GetCancel: INTEGER;
		var
			dummyTester: INTEGER;
	begin
		dummyTester := GetDefault;
		if dummyTester > 0 then
			GetCancel := 2
		else
			GetCancel := 0;
	end;
	function GetArrowCurs: Cursor;
		type
			LongWordPtr = ^LONGINT;
		const
			arrowOffset = -108;
			CurrentA5 = $904;
		var
			arrowPtr: CursPtr;
			myLongwordPtr: LongwordPtr;
	begin
		myLongwordPtr := LongwordPtr(CurrentA5);
		myLongwordPtr := LongWordPtr(myLongWordPtr^);
		arrowPtr := CursPtr(myLongwordPtr^ + arrowOffset);
		GetArrowCurs := arrowPtr^;
	end;
	function TheFilter (theDialog: DialogPtr; var theEvent: EventRecord; var itemHit: INTEGER): BOOLEAN;
		var
			curs: cursor;
			theChar: INTEGER;
		procedure PushButton (itemNo: INTEGER);
			var
				itemType: INTEGER;
				itemHandle: Handle;
				itemBox: Rect;
				finalTicks: longint;
		begin
			GetDItem(theDialog, itemNo, itemType, itemHandle, itemBox);
			if itemType = ctrlItem + btnCtrl then
				begin
					HiliteControl(ControlHandle(itemHandle), btnOn);
					Delay(3, finalTicks);
					HiliteControl(ControlHandle(itemHandle), 0);
				end;
		end;
	begin
		itemHit := 0;
		TheFilter := false;
		case theEvent.what of
			keyDown, autoKey: 
				begin
					theChar := BitAnd(theEvent.message, charCodeMask);
					case theChar of
						$0D, $03:  {return or enter}
							begin
								theItem := getDefault;
								if theItem > 0 then
									begin
										PushButton(theItem);
										TheFilter := true;
										itemHit := theItem;
									end;
							end;
						$2E, $1B: 
							begin
								theItem := getCancel;
								if theItem > 0 then
									begin
										PushButton(theItem);
										TheFilter := TRUE;
										itemHit := theItem;
									end;
							end;
					end; {case thekey}
				end; {keydown, autokey}
		end; {case theEvent.what}
	end; {TheFilter}

{Dialog <DLOG Name>,<defaultBoolean>}
	procedure Main (paramPtr: XCmdPtr);
		var
			demoStr: str255;
		procedure HCReturn (theMsg: Str255);
		begin
			paramPtr^.returnValue := PasToZero(paramPtr, theMsg);
		end;
	begin
		if paramPtr^.paramCount = 0 then
			begin
				HCReturn('Dialog XCMD 1.0, ©1995 Madison Charlton');
				NumToStr(paramPtr, err, str);
				HCReturn(Concat('Error: ', str));
				exit(main);
			end;
{Get values from params}
		ZeroToPas(paramPtr, paramPtr^.params[1]^, dlogIDstr);
{Get the resource}
		mydlog := GetNamedResource('DLOG', dlogIDstr);
		err := ResError;
		if (mydlog = nil) or (err <> noErr) then
			begin
				NumToStr(paramPtr, err, str);
				HCReturn(Concat('Error: ', str));
				exit(main);
			end;
		HNoPurge(mydlog);
		GetResInfo(mydlog, dlogID, dummyType, dlogIDstr);
		err := ResError;
		if err <> noErr then
			begin
				NumToStr(paramPtr, err, str);
				HCReturn(Concat('Error: ', str));
				exit(main);
			end;
		DialogHandle := DialogTHndl(mydlog);
		dlogPtr := GetNewDialog(dlogID, nil, Pointer(-1));
		ShowWindow(dlogPtr);
		BringToFront(dlogPtr);
		SetPort(dlogPtr);
		ArrowCurs := GetArrowCurs;
		ModalDialog(@TheFilter, itemHit);
		HPurge(mydlog);
		DisposDialog(dlogPtr);
		NumToStr(paramPtr, itemHit, demoStr);
		HCReturn(demoStr);
	end;
end.