!include "MUI2.nsh"
!include "nsDialogs.nsh"
!include "LogicLib.nsh"
!include "nsArray.nsh"
!include "Sections.nsh"

Var SelectLangPage
Var SelectLingoBox
Var sqLangNum
Var TotalLang
Var TotalLangLabel


Section "Arabic_Lebanon" SEC_ARABIC_LEBANON
    SetOutPath "$INSTDIR\Arabic_Lebanon"
    File /r "${srcDir1}\Arabic_Lebanon\*"
SectionEnd


Section "Chinese_Simplified" SEC_CHINESE_SIMPLIFIED
    SetOutPath "$INSTDIR\Chinese_Simplified"
    File /r "${srcDir1}\Chinese_Simplified\*"
SectionEnd

Section "Chinese_Traditional" SEC_CHINESE_TRADITIONAL
    SetOutPath "$INSTDIR\Chinese_Traditional"
    File /r "${srcDir1}\Chinese_Traditional\*"
SectionEnd

Section "Dutch_Standard" SEC_DUTCH_STANDARD
    SetOutPath "$INSTDIR\Dutch_Standard"
    File /r "${srcDir1}\Dutch_Standard\*"
SectionEnd

Section "English_Canadian" SEC_ENGLISH_CANADIAN
    SetOutPath "$INSTDIR\English_Canadian"
    File /r "${srcDir1}\English_Canadian\*"
SectionEnd

Section "English_GenericEMEA" SEC_ENGLISH_GENERICEMEA
    SetOutPath "$INSTDIR\English_GenericEMEA"
    File /r "${srcDir1}\English_GenericEMEA\*"
SectionEnd

Section "English_Lebanon" SEC_ENGLISH_LEBANON
    SetOutPath "$INSTDIR\English_Lebanon"
    File /r "${srcDir1}\English_Lebanon\*"
SectionEnd

Section "English_Sample" SEC_ENGLISH_SAMPLE
    SetOutPath "$INSTDIR\English_Sample"
    File /r "${srcDir1}\English_Sample\*"
SectionEnd

Section "English_UK" SEC_ENGLISH_UK
    SetOutPath "$INSTDIR\English_UK"
    File /r "${srcDir1}\English_UK\*"
SectionEnd

Section "Flemish_BelgiumOld" SEC_FLEMISH_BELGIUMOLD
    SetOutPath "$INSTDIR\Flemish_BelgiumOld"
    File /r "${srcDir1}\Flemish_BelgiumOld\*"
SectionEnd

Section "French_Belgium" SEC_FRENCH_BELGIUM
    SetOutPath "$INSTDIR\French_Belgium"
    File /r "${srcDir1}\French_Belgium\*"
SectionEnd

Section "French_Canadian" SEC_FRENCH_CANADIAN
    SetOutPath "$INSTDIR\French_Canadian"
    File /r "${srcDir1}\French_Canadian\*"
SectionEnd

Section "French_Standard" SEC_FRENCH_STANDARD
    SetOutPath "$INSTDIR\French_Standard"
    File /r "${srcDir1}\French_Standard\*"
SectionEnd

Section "German_Standard" SEC_GERMAN_STANDARD
    SetOutPath "$INSTDIR\German_Standard"
    File /r "${srcDir1}\German_Standard\*"
SectionEnd

Section "Norwegian_Standard" SEC_NORWEGIAN_STANDARD
    SetOutPath "$INSTDIR\Norwegian_Standard"
    File /r "${srcDir1}\Norwegian_Standard\*"
SectionEnd

Section "Portugal_Standard" SEC_PORTUGAL_STANDARD
    SetOutPath "$INSTDIR\Portugal_Standard"
    File /r "${srcDir1}\Portugal_Standard\*"
SectionEnd

Section "Quebec_Standard" SEC_QUEBEC_STANDARD
    SetOutPath "$INSTDIR\Quebec_Standard"
    File /r "${srcDir1}\Quebec_Standard\*"
SectionEnd

Section "Russian_Standard" SEC_RUSSIAN_STANDARD
    SetOutPath "$INSTDIR\Russian_Standard"
    File /r "${srcDir1}\Russian_Standard\*"
SectionEnd

Section "Spanish_Sample" SEC_SPANISH_SAMPLE
    SetOutPath "$INSTDIR\Spanish_Sample"
    File /r "${srcDir1}\Spanish_Sample\*"
SectionEnd

Section "Spanish_Standard" SEC_SPANISH_STANDARD
    SetOutPath "$INSTDIR\Spanish_Standard"
    File /r "${srcDir1}\Spanish_Standard\*"
SectionEnd

Section "Sweden_Standard" SEC_SWEDEN_STANDARD
    SetOutPath "$INSTDIR\Sweden_Standard"
    File /r "${srcDir1}\Sweden_Standard\*"
SectionEnd


Function SelectLang_CreatePage
    nsDialogs::Create 1018
    Pop $SelectLangPage
    ${If} $SelectLangPage == error
        Abort
    ${EndIf}

    !insertmacro MUI_HEADER_TEXT "Select Language" "Please select a language to continue."

    ; Create listbox
    ${NSD_CreateListBox} 10u 10u 200u 100u $SelectLingoBox
    Pop $SelectLingoBox

    ; Create label below listbox
    ;${NSD_CreateLabel} 10u 120u 200u 12u "Languages: (loading...)"
    ;Pop $TotalLangLabel

    ; Attach click event
    ${NSD_OnChange} $SelectLingoBox SelectLang_OnClick

    ; Populate listbox with languages

    nsArray::Length arrDir
    pop $TotalLang
    IntOp $TotalLang $TotalLang - 1
    ;${NSD_SetText} $TotalLangLabel "Total Languages: $TotalLang"
    ${ForEach} $0 0 $TotalLang + 1
        nsArray::Get arrDir $0
        pop $DirName
        ${NSD_LB_AddString} $SelectLingoBox "$DirName"
    ${Next}

    GetDlgItem $1 $HWNDPARENT 1
    EnableWindow $1 0

    nsDialogs::Show
FunctionEnd



Function SelectLang_OnClick
    ; Enable NEXT button once user makes a selection
    GetDlgItem $1 $HWNDPARENT 1
    EnableWindow $1 1
FunctionEnd

Function SelectLang_NextButtonClick
    ; Get selected language
    ${NSD_LB_GetSelection} $SelectLingoBox $sqLang

    SectionSetFlags ${SEC_ARABIC_LEBANON} 0
    SectionSetFlags ${SEC_CHINESE_SIMPLIFIED} 0
    SectionSetFlags ${SEC_CHINESE_TRADITIONAL} 0
    SectionSetFlags ${SEC_DUTCH_STANDARD} 0
    SectionSetFlags ${SEC_ENGLISH_CANADIAN} 0
    SectionSetFlags ${SEC_ENGLISH_GENERICEMEA} 0
    SectionSetFlags ${SEC_ENGLISH_LEBANON} 0
    SectionSetFlags ${SEC_ENGLISH_SAMPLE} 0
    SectionSetFlags ${SEC_ENGLISH_UK} 0
    SectionSetFlags ${SEC_FLEMISH_BELGIUMOLD} 0
    SectionSetFlags ${SEC_FRENCH_BELGIUM} 0
    SectionSetFlags ${SEC_FRENCH_CANADIAN} 0
    SectionSetFlags ${SEC_FRENCH_STANDARD} 0
    SectionSetFlags ${SEC_GERMAN_STANDARD} 0
    SectionSetFlags ${SEC_NORWEGIAN_STANDARD} 0
    SectionSetFlags ${SEC_PORTUGAL_STANDARD} 0
    SectionSetFlags ${SEC_QUEBEC_STANDARD} 0
    SectionSetFlags ${SEC_RUSSIAN_STANDARD} 0
    SectionSetFlags ${SEC_SPANISH_SAMPLE} 0
    SectionSetFlags ${SEC_SPANISH_STANDARD} 0
    SectionSetFlags ${SEC_SWEDEN_STANDARD} 0

    ${If} $sqLang == "Arabic_Lebanon"
        SectionSetFlags ${SEC_ARABIC_LEBANON} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Chinese_Simplified"
        SectionSetFlags ${SEC_CHINESE_SIMPLIFIED} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Chinese_Traditional"
        SectionSetFlags ${SEC_CHINESE_TRADITIONAL} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Dutch_Standard"
        SectionSetFlags ${SEC_DUTCH_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "English_Canadian"
        SectionSetFlags ${SEC_ENGLISH_CANADIAN} ${SF_SELECTED}
    ${ElseIf} $sqLang == "English_GenericEMEA"
        SectionSetFlags ${SEC_ENGLISH_GENERICEMEA} ${SF_SELECTED}
    ${ElseIf} $sqLang == "English_Lebanon"
        SectionSetFlags ${SEC_ENGLISH_LEBANON} ${SF_SELECTED}
    ${ElseIf} $sqLang == "English_Sample"
        SectionSetFlags ${SEC_ENGLISH_SAMPLE} ${SF_SELECTED}
    ${ElseIf} $sqLang == "English_UK"
        SectionSetFlags ${SEC_ENGLISH_UK} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Flemish_BelgiumOld"
        SectionSetFlags ${SEC_FLEMISH_BELGIUMOLD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "French_Belgium"
        SectionSetFlags ${SEC_FRENCH_BELGIUM} ${SF_SELECTED}
    ${ElseIf} $sqLang == "French_Canadian"
        SectionSetFlags ${SEC_FRENCH_CANADIAN} ${SF_SELECTED}
    ${ElseIf} $sqLang == "French_Standard"
        SectionSetFlags ${SEC_FRENCH_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "German_Standard"
        SectionSetFlags ${SEC_GERMAN_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Norwegian_Standard"
        SectionSetFlags ${SEC_NORWEGIAN_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Portugal_Standard"
        SectionSetFlags ${SEC_PORTUGAL_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Quebec_Standard"
        SectionSetFlags ${SEC_QUEBEC_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Russian_Standard"
        SectionSetFlags ${SEC_RUSSIAN_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Spanish_Sample"
        SectionSetFlags ${SEC_SPANISH_SAMPLE} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Spanish_Standard"
        SectionSetFlags ${SEC_SPANISH_STANDARD} ${SF_SELECTED}
    ${ElseIf} $sqLang == "Sweden_Standard"
        SectionSetFlags ${SEC_SWEDEN_STANDARD} ${SF_SELECTED}
    ${EndIf}
FunctionEnd


;Function .onInit
         ;nsArray::SetList arrDir "Arabic_Lebanon" "Chinese_Simplified" "Chinese_Traditional" "Dutch_Standard" "English_Canadian" "English_GenericEMEA" "English_Lebanon" "English_Sample" "English_UK" "Flemish_BelgiumOld" "French_Belgium" "French_Canadian" "French_Standard" "German_Standard" "Norwegian_Standard" "Portugal_Standard" "Program" "Quebec_Standard" "Russian_Standard" "Spanish_Sample" "Spanish_Standard" "Sweden_Standard"
;FunctionEnd
; ------------------------------
; Page Order
; ------------------------------
;Page Custom SelectLang_CreatePage SelectLang_NextButtonClick
;Page InstFiles

;Section "start"
    ;${nsArray_ToString} arrDir $0
    ;DetailPrint $0
;SectionEnd
