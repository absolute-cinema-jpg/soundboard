set audioFilesDirectory to "path/to/audiofiles"

set audioFiles to {Â
	{name:"filename1.wav", display:"display name 1"}, Â
	{name:"filename2.wav", display:"display name 2"}, Â
	{name:"filename3.wav", display:"display name 3"} Â
		}

set dialogText to "Please choose from the following:" & return
set counter to 1

repeat with thisLine in audioFiles
	set dialogText to dialogText & counter & "  " & (display of thisLine) & return
	set counter to counter + 1 --increment the counter
end repeat

set userInput to text returned of (display dialog dialogText default answer "")

try
	set userChoice to userInput as integer -- Convert input to an integer
	if userChoice < 1 or userChoice > (count of audioFiles) then
		error "Invalid choice. Please enter a number between 1 and " & (count of audioFiles)
	end if
on error
	display dialog "Invalid input. Please type a number between 1 and " & (count of audioFiles)
	return
end try

set chosenFile to name of item userInput of audioFiles

do shell script "afplay " & audioFilesDirectory & "/" & chosenFile
