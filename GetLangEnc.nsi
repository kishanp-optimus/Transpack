!include "nsArray.nsh"
!include "FileFunc.nsh"
!include "StrFunc.nsh"
!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "nsDialogs.nsh"
!include "Sections.nsh"

${Using:StrFunc} StrStr

;Var TempLine

Function GetLangEnc1
    ClearErrors
    FileOpen $FileHandle "$LingoResortFile" "r"
    ${If} ${Errors}
        DetailPrint "Error: Cannot open file $LingoResortFile"
        Return
    ${EndIf}

    ${DoUntil} ${Errors}
        FileRead $FileHandle $TempLine
        ${If} $TempLine == ""
              Return
        ${EndIf}
        ${If} $TempLine != ""
              nsArray::Set aEncoding /key=$aCount $TempLine
              IntOp $aCount $aCount + 1
        ${EndIf}
    ${loop}
    FileClose $FileHandle
FunctionEnd

Function GetLangEnc2
         ; Implemenation
         nsArray::Length arrDir
         pop $0
         StrCpy $i 0
         ;DetailPrint "Length is $0"
         ${ForEach} $i 0 $0 + 1
                    nsArray::Get arrDir $i
                    pop $DirName
                    nsArray::Length aEncoding
                    pop $1
                    ;DetailPrint "$i $DirName $1"
                    StrCpy $j 0
                                ${ForEach} $j 0 $1 + 1
                                           nsArray::Get aEncoding $j
                                           pop $TempLine
                                           ${StrStr} $FoundPos $TempLine $DirName
                                           ${If} $FoundPos != ""
                                                 nsArray::Get aEncoding $j
                                                 pop $TempLine
                                                 nsArray::Set sqLangEnc /key=$i $TempLine
                                                 ;DetailPrint "$j $TempLine $i "
                                                 goto next
                                            ${EndIf}
                                ${Next}
          next:
         ${Next}
FunctionEnd

;Section
       ;StrCpy $LingoResortFile "c:\Users\kishan.payadi\OneDrive\KishanCode\NSIS\LingoInstall 1\LingoInstall_NSISSetup\Build35\work\LingoResortConfig.txt"
       ;StrCpy $aCount 0
       ;Call GetLangEnc1
       ;DetailPrint "Total count is $aCount"
       ;${nsArray_ToString} aEncoding $0
       ;DetailPrint $0
       ;nsArray::SetList arrDir "Arabic_Lebanon" "Chinese_Simplified" "Chinese_Traditional" "Dutch_Standard" "English_Canadian" "English_GenericEMEA" "English_Lebanon" "English_Sample" "English_UK" "Flemish_BelgiumOld" "French_Belgium" "French_Canadian" "French_Standard" "German_Standard" "Norwegian_Standard" "Portugal_Standard" "Program" "Quebec_Standard" "Russian_Standard" "Spanish_Sample" "Spanish_Standard" "Sweden_Standard"
       ;Call GetLangEnc2
       ;${nsArray_ToString} sqLangEnc $0
       ;DetailPrint $0
;SectionEnd