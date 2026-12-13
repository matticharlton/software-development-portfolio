program TableMaker;
	var
		myTE: TEHandle;
		numrows: Integer;
		tempstring: Str255;
		templong: longint;
		i: Integer;
		isTH: boolean;

	procedure InsertText (ttr: Str255);
		var
			x: Integer;
	begin
		for x := 1 to length(ttr) do begin
				TEKey('a', myTE);
			end;
	end;

	procedure EmptyText;
		var
			j: integer;
	begin
		for j := 0 to 32767 do
			TEKey(Chr(8), myTE);
	end;

begin
	ShowText;
	WriteLn('TableMaker 1.0');
	WriteLn('©1996 Madison Charlton');
	Write('Number of horizontal rows:');
	ReadLn(tempstring);
	StringToNum(tempstring, templong);
	numrows := templong;
	InsertText('<TABLE BORDER>');
	for i := 1 to numrows do begin
			InsertText('<TR>');
			WriteLn('a=TH b=TD c=/TR');
			Write('Entry type?');
			Read(tempstring);
			if (tempstring = 'a') or (tempstring = 'A') then begin
					isTH := true;
					InsertText('<TH>');
				end
			else if (tempstring = 'c') or (tempstring = 'C') then begin
					InsertText('</TR>');
					Cycle;
				end
			else begin
					isTH := false;
					InsertText('<TD>');
				end;
			Write('Data:');
			ReadLn(tempstring);
			InsertText(tempstring);
			if isTH = true then
				InsertText('</TH>')
			else
				InsertText('</TD>');
		end;
end.