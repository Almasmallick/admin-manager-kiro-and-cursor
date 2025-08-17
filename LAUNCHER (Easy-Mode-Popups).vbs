' School Management System - Admin Portal Launcher
' VBScript Version (Simplified & More Reliable)

Option Explicit

Dim objShell, currentDir

' Create shell object
Set objShell = CreateObject("WScript.Shell")

' Get the directory where the script is located
currentDir = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)

' Set the current directory for the shell
objShell.CurrentDirectory = currentDir

' Display a friendly message
MsgBox "School Management System - Admin Portal" & vbCrLf & vbCrLf & _
       "The application launcher will now start." & vbCrLf & vbCrLf & _
       "A command-line window will open to show the server status." & vbCrLf & vbCrLf & _
       "Click OK to begin...", vbInformation, "Admin Portal Launcher"
       
' Run the reliable command-line launcher (.bat file)
' The "cmd /c" ensures the window stays open to show logs
objShell.Run "cmd /k """ & currentDir & "\LAUNCHER (Command-Line).bat""", 1, False

' Give a final confirmation
WScript.Sleep 3000
MsgBox "The launcher has started!" & vbCrLf & vbCrLf & _
       "Check the new command window for progress." & vbCrLf & _
       "The admin portal should open in your browser shortly.", vbInformation, "Server Starting" 