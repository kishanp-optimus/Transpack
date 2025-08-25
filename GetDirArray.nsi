!include "nsArray.nsh"


;Function GetDirArray
         ; implementation of the function, make sure of the syntax of the NSarray.
         ; Before its implemenation see about the file handle function.
         ;StrCpy $DirCount 0
         ;FindFirst $FindHandle $FindResult "$srcDir\*"
         ;IfErrors done
         ;DetailPrint "Inside GetDirArray"
         ;loop:
         ;     ${If} $FindResult == '.'
          ;          ${OrIf} $FindResult == '..'
          ;                  FindNext $FindHandle $FindResult
           ;                 IfErrors done loop
           ;   ${Else}
           ;          nsArray::Set arrDir /key=$DirCount $FindResult
           ;          IntOp $DirCount $DirCount + 1
            ;  ${EndIf}
         ;next:
          ;    FindNext $FindHandle $FindResult
         ;     IfErrors done loop
         ;done:
         ;     FindClose $FindHandle
;FunctionEnd


Function GetDirArray
         FileOpen $0 "$sqcurdir\LingoResortConfig.txt" r
         StrCpy $DirCount 0
         ${Do}
              ClearErrors
              FileRead $0 $1
              ${If} ${Errors}
                    ${ExitDo} ; reached EOF
              ${EndIf}
              ;!insertmacro GET_STRING_TOKEN $1 $Index
              ;pop $2
              ; Trim CR/LF (remove trailing CR/LF safely)
              StrCpy $1 $1 -2

              ; Skip empty lines
              ${If} $1 == ""
                    ${Continue}
              ${EndIf}

              ${StrTok} $2 $1 "," "0" "1"
              DetailPrint $2 ; ? print the actual line
              nsArray::Set arrDir /key=$DirCount $2
              IntOp $DirCount $DirCount + 1
         ${Loop}

FunctionEnd
;Section
       ;StrCpy $srcDir "c:\Users\kishan.payadi\OneDrive\KishanCode\NSIS\LingoInstall 1\LingoInstall_NSISSetup\Build35\work\LangPack"
       ;Call GetDirArray
       ;DetailPrint $DirCount
       ;${nsArray_ToString} ArrDir $R0
       ;DetailPrint $R0
;SectionEnd

; Question-: In the orignal code it is preprocessor directive, so it will run during compile time. But now in this case I will it execute as expected when I include this file in the transpack?

; Fact-: When the page Inst Files is reached all the sections are called automatically I need to see if I should call the inst files before the first page or should I use the for loop macro which is compile time?

; Most prolly I will have to use for loop compile time macro.