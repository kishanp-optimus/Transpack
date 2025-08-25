var arrDir
var sqLangEnc
var sqLang
var sqcurdir
var srcDir
var LingoResortFile
var Temp1
var buildlang
var defaultLang
var defaultLangEncVar
Var aEncoding
Var aCount
Var sqEncoding
Var sqCount
Var FileHandle
Var TempLine
Var DirName
Var i
Var j
Var FoundPos
Var FindHandle
Var FindResult
Var DirCount
Var sqini
RequestExecutionLevel admin
!define srcDir1 "c:\Users\kishan.payadi\OneDrive\KishanCode\NSIS\LingoInstall 1\LingoInstall_NSISSetup\Build35\work\LangPack"
!include "nsArray.nsh"
!include "FileFunc.nsh"
!include "StrFunc.nsh"
${Using:StrFunc} StrStr
${Using:StrFunc} StrTok
!include "LogicLib.nsh"
!include "FileFunc.nsh"
!include "WordFunc.nsh"
!include "MUI2.nsh"
!include "nsDialogs.nsh"
!include "SelectLangGUI.nsi"
!include "GetDirArray.nsi"
!include "GetLangEnc.nsi"
!include "nsArray.nsh"
; Define constants
!ifndef sqver
        !define sqver "3.5x.00000"
        !define winSqVer "11.7x.0000.0"
!endif

!ifndef winSqVer
        !define winSqVer "11.7x.0000.0"
!endif

!ifndef src
        !define src "Build35"
!endif
!ifdef buildlang
       !define outputName "sqTransSetup-${buildlang}-${sqver}"
       !define outputManName "sqTransSetup-${buildlang}-manifest-${sqver}.txt"
!else
     !define outputName "sqTransSetup-${sqver}"
     !define outputManName "sqTransSetup-manifest_${sqver}.txt"
!endif
; Basic Installer settings

Name "Squirrel Translation"
Caption "Squirrel Translation ${sqver}"
OutFile "${outputName}.exe"


Function checkLabour
         ClearErrors
         ReadEnvStr $0 "Labour"
         ${If} ${Errors}
               push 0
         ${Else}
                push 1
         ${EndIf}
FunctionEnd

Function checkMember
         ClearErrors
         ReadEnvStr $0 "Member"
         ${If} ${Errors}
               push 0
         ${Else}
                push 1
         ${EndIf}
FunctionEnd

; Function isSelectedLang

Function isSelectedLang
         ; Implementation
         Pop $0 ; Language name to check
         ${If} $0 == $sqLang
               Push 1
         ${Else}
                Push 0
         ${EndIf}
FunctionEnd

; Function Create Lingo Resort
Function createLingoResort
         ; Implemenation
         ; Open or Create the file
         ; Make sure of the fact that sqcurdir exist!
         StrCpy $R9 "$sqcurdir\browser\LingoResort.txt"
         FileOpen $0 $R9 w
         ; Make sure that defaultLangEnc also exist
         FileWrite $0 "$\n[$defaultLangEnc]$\n"
         FileClose $0
         ;DetailPrint "Create LingoResort.txt"
         ;DetailPrint "LingoResort.txt: Added Language => '$defaultLang'. Encoding: '$defaultLangEnc'"

         nsArray::Length arrDir
         Pop $0
         IntOp $0 $0 - 1
         ;DetailPrint $0
         ${ForEach} $1 0 $0 + 1
                    nsArray::Get arrDir $1
                    pop $R2
                    IfFileExists "$sqcurdir\work\langpack\$R2\*.*" 0 +6
                    nsArray::Get sqLangEnc $1
                    pop $2
                    FileOpen $3 $R9 a
                    FileSeek $3 0 END
                    FileWrite $3 "$\r$\n[$2]$\r$\n"
                    FileClose $3
         ${Next}
         ; Iterate it the arrDir to check if the file exist.
         ; Check if the file exist?
         ; If Exist then add the sqLangEnc to the langResort.txt
FunctionEnd


; Funcion CheckVerInstalled
; No need to do as I don't even have nthost.
Function CheckVerInstalled
         ; Implementation
FunctionEnd

; Function getSQDbName
; no need to do as we don't use it now.
Function getSQDbName
         ; Implemenation
FunctionEnd

; Function CheckSQLColl
; No need to do it now.
Function CheckSQLCol
         ; Impelementation
FunctionEnd

; Function postinstall, i.e. CurStepChanged
; Test it as well.
Function PostInstall
         ; Implemenation
         Call createLingoResort
         Call checkLabour
         Pop $0
         ${If} $0 == 1
               DetailPrint "Setting up Labour configuration"
               nsExec::ExecToLog 'cmd.exe /C cd /D "$INSTDIR\\Browser\\$sqLang" & ren *ptional.htm *ptional.htm.backup & ren *ptionalLabour.htm *ptional.htm'
               Pop $0

               ${If} $0 == 0
                     DetailPrint "Labour setup successful for $sqLang"
               ${Else}
                      DetailPrint "Labour setup failed for $sqLang"
               ${EndIf}
         ${EndIf}
         Call checkMember
         Pop $0
         ${If} $0 == 1
               DetailPrint "Setting up Member configuration"
               nsExec::ExecToLog 'cmd.exe /C cd /D "$INSTDIR\\Browser\\$sqLang" & ren setup.htm setup~original.htm & copy /Y setup~member.htm setup.htm'
               Pop $0

               ${If} $0 == 0
                     DetailPrint "Member setup successful for $sqLang"
               ${Else}
                      DetailPrint "Member setup failed for $sqLang"
               ${EndIf}
         ${EndIf}
FunctionEnd

; Initialize wizard / .OnGUIInit

Function .onGUIInit
         ; Implemenation
         Call GetDirArray
         Call GetLangEnc1
         Call GetLangEnc2
FunctionEnd

; Function onInit, i.e. InitializeSetup

!define LingoResortConfig "c:\Users\kishan.payadi\OneDrive\KishanCode\NSIS\LingoInstall 1\LingoInstall_NSISSetup\Build35\work"
Function .onInit

         ; Do it with EnvVarible Later

         StrCpy $sqcurdir "C:\Program Files (x86)\LingoInstall"
         StrCpy $Temp1 "C:\Program Files (x86)"
         StrCpy $INSTDIR $sqcurdir

         StrCpy $srcDir "c:\Users\kishan.payadi\OneDrive\KishanCode\NSIS\LingoInstall 1\LingoInstall_NSISSetup\Build35\work\LangPack"

         StrCpy $LingoResortFile "c:\Users\kishan.payadi\OneDrive\KishanCode\NSIS\LingoInstall 1\LingoInstall_NSISSetup\Build35\work\LingoResortConfig.txt"
         
         
         SetOutPath $INSTDIR
         File "${LingoResortConfig}\LingoResortConfig.txt"

         ; Do it with EnvVarible Later

         StrCpy $sqcurdir "C:\Program Files (x86)\LingoInstall"
         StrCpy $Temp1 "C:\Program Files (x86)"
         StrCpy $INSTDIR $sqcurdir

         StrCpy $srcDir "c:\Users\kishan.payadi\OneDrive\KishanCode\NSIS\LingoInstall 1\LingoInstall_NSISSetup\Build35\work\LangPack"

         StrCpy $aCount 0
         
         ; Variables for TLS detection
         StrCpy $R1 0 ; tmpFlag1
         StrCpy $R2 0 ; tmpFlag2
         ; Labor environment check
         ReadEnvStr $0 "Labour"
         DetailPrint "Labour env=$0"

         ; Set INI file path
         StrCpy $sqini "sqcurdir\\sqInstall.ini"

         ; Check TLS 1.0 Client settings
         ReadRegDWORD $0 HKLM "SYSTEM\\CurrentControlSet\\Control\\SecurityProviders\\SCHANNEL\\Protocols\\TLS 1.0\\Client" "DisabledByDefault"
         ${If} $0 == 1
               StrCpy $R1 1
         ${EndIf}

         ReadRegDWORD $0 HKLM "SYSTEM\\CurrentControlSet\\Control\\SecurityProviders\\SCHANNEL\\Protocols\\TLS 1.0\\Client" "Enabled"
         ${If} $0 == 0
               StrCpy $R1 1
         ${EndIf}

         ; Check TLS 1.0 Server settings
         ReadRegDWORD $0 HKLM "SYSTEM\\CurrentControlSet\\Control\\SecurityProviders\\SCHANNEL\\Protocols\\TLS 1.0\\Server" "DisabledByDefault"
         ${If} $0 == 1
               StrCpy $R2 1
         ${EndIf}

         ReadRegDWORD $0 HKLM "SYSTEM\\CurrentControlSet\\Control\\SecurityProviders\\SCHANNEL\\Protocols\\TLS 1.0\\Server" "Enabled"
         ${If} $0 == 0
               StrCpy $R2 1
         ${EndIf}

         ; Determine if TLS 1.0 is disabled
         ${If} $R1 == 1
         ${AndIf} $R2 == 1
                  WriteINIStr $sqini "Database" "IsTLS1_0_Disabled" "1"
                  WriteINIStr $sqini "Database" "ODBC_DLL" "msodbcsql13.dll"
                  WriteINIStr $sqini "Database" "ODBC_Driver" "ODBC Driver 13 for SQL Server"
                  WriteINIStr $sqini "Database" "OLE_Provider" "MSOLEDBSQL"
                  DetailPrint "TLS 1.0 is disabled, using modern ODBC drivers"
         ${Else}
                WriteINIStr $sqini "Database" "IsTLS1_0_Disabled" "0"
                WriteINIStr $sqini "Database" "ODBC_DLL" "sqlsrv32.dll"
                WriteINIStr $sqini "Database" "ODBC_Driver" "SQL Server"
                WriteINIStr $sqini "Database" "OLE_Provider" "SQLOLEDB"
                DetailPrint "TLS 1.0 is enabled, using legacy ODBC drivers"
         ${EndIf}

         ; Read back for verification
         ReadINIStr $0 $sqini "Database" "ODBC_DLL"
         DetailPrint "In InitializeSetup(), ODBC_DLL= $0"


         ; Validation - abort if failures
         ${If} $sqcurdir == ""
               MessageBox MB_ICONSTOP "Could not find SQCURDIR environment variable. Is Squirrel Installed?"
               Abort
         ${EndIf}
FunctionEnd

Section "InstallFiles"
        ; Implemenation
        ; Create SqInterim.lst for data converter
        WriteINIStr "$sqcurdir\SqInterim.lst" "Drives" "Gib" "GibString"
        WriteINIStr "$sqcurdir\SqInterim.lst" "ModuleState" "Gib" "GibString"
        WriteINIStr "$sqcurdir\SqInterim.lst" "InstallType" "Type" "NEW"
SectionEnd


; Section PostInstall.

Section "PostInstall"
        ; Implemenation
        call PostInstall
SectionEnd



; Pages Sections
Page custom SelectLang_CreatePage SelectLang_NextButtonClick
!insertmacro MUI_PAGE_INSTFILES
Function .onInstSuccess
         SetRebootFlag true
FunctionEnd