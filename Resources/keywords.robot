*** Settings ***
Resource    variables.robot
Library     AppiumLibrary
Library     DateTime
Library     String
Library     Collections

*** Keywords ***
Open Minimal Todo App
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM}    deviceName=${DEVICE_NAME}
    ...    app=${APP}    automationName=${AUTOMATION_NAME}
    ...    appPackage=${APP_PACKAGE}    appActivity=${APP_ACTIVITY}
    ...    autoGrantPermissions=true    noReset=false

Close App
    Close Application

Navigate to Setting Page
    Wait Until Element Is Visible    ${MORE_OPTIONS_BUTTON}    15s
    Click Element    ${MORE_OPTIONS_BUTTON}
    Wait Until Element Is Visible    ${SETTING_OPTION}    5s
    Click Element    ${SETTING_OPTION}

Toggle Night Mode
    [Arguments]    ${expect_text}
    Wait Until Element Is Visible    ${NIGHT_MODE_CHECKBOX}    10s
    Click Element    ${NIGHT_MODE_CHECKBOX}
    Wait Until Page Contains    ${expect_text}    5s

Tap Add Item Button
    Wait Until Element Is Visible    ${ADD_ITEM_BUTTON}    15s
    Click Element    ${ADD_ITEM_BUTTON}
    Wait Until Element Is Visible    ${TITLE_DESC_INPUT}    10s

Input Task Title
    [Arguments]    ${text}
    Input Text    ${TITLE_DESC_INPUT}    ${text}
    Run Keyword And Ignore Error    Hide Keyboard

Tap Save Button
    Sleep    1s
    Click Element    ${SAVE_TODO_BTN}

Tap Remind Me Switch
    Click Element    ${REMIND_ME_SWITCH}

Select Future Date
    Click Element    ${DATE_INPUT}
    ${day}=           Get Current Date    increment=3 days    result_format=%#d
    ${month_year}=    Get Current Date    increment=3 days    result_format=%B %Y
    ${final_date}=    Set Variable        ${day} ${month_year}
    Wait Until Element Is Visible    accessibility_id=${final_date}    10s
    Click Element    accessibility_id=${final_date}
    Click Element    ${OK_BUTTON}

Verify Item Exists
    [Arguments]    ${name}
    Wait Until Page Contains    ${name}    10s

Verify Item Not Exists
    [Arguments]    ${name}
    Sleep    2s
    Page Should Not Contain Text    ${name}

Verify Main Page Is Shown
    Wait Until Element Is Visible    ${ADD_ITEM_BUTTON}    15s

Edit Item Name
    [Arguments]    ${old_name}    ${new_name}
    Wait Until Page Contains    ${old_name}    10s
    Click Text    ${old_name}
    Wait Until Element Is Visible    ${TITLE_DESC_INPUT}    10s
    Clear Text    ${TITLE_DESC_INPUT}
    Input Text    ${TITLE_DESC_INPUT}    ${new_name}
    Tap Save Button

Swipe To Delete Item
    [Arguments]    ${name}
    Wait Until Page Contains    ${name}    10s
    ${rect}=    Get Element Rect    xpath=//*[contains(@text,'${name}')]
    ${start_x}=    Evaluate    ${rect['x']} + (${rect['width']} * 0.9)
    ${start_y}=    Evaluate    ${rect['y']} + (${rect['height']} / 2)
    ${end_x}=      Evaluate    ${rect['x']} + (${rect['width']} * 0.1)
    ${end_y}=      Evaluate    ${rect['y']} + (${rect['height']} / 2)
    
    Swipe    start_x=${start_x}    start_y=${start_y}    end_x=${end_x}    end_y=${end_y}    duration=300

Click Night Mode Checkbox
    Wait Until Element Is Visible    ${NIGHT_MODE_CHECKBOX}    5s
    Click Element    ${NIGHT_MODE_CHECKBOX}

Verify Night Mode is On
    Wait Until Page Contains    Night mode is on    5s

Verify Night Mode is OFF
    Wait Until Page Contains    Night mode is off    5s

# --- Todo Actions ---
Navigate To Add Item Page
    [Arguments]    ${text_verify}
    Wait Until Element Is Visible    ${ADD_ITEM_BUTTON}    15s
    Click Element    ${ADD_ITEM_BUTTON}
    Wait Until Page Contains    ${text_verify}    10s

Input Title
    [Arguments]    ${text}
    Input Text    ${TITLE_DESC_INPUT}    ${text}
    Run Keyword And Ignore Error    Hide Keyboard

Tap Remind Me Switch Button
    Click Element    ${REMIND_ME_BUTTON}

Tap Time Edit
    Click Element    ${TIME_INPUT}

Select Today Date
    [Documentation]    คลิกที่วันที่แล้วกด OK เพื่อยืนยันว่าเป็น "วันนี้"
    Wait Until Element Is Visible    ${DATE_INPUT}    10s
    Click Element    ${DATE_INPUT}
    Wait Until Element Is Visible    ${OK_BUTTON}    5s
    Click Element    ${OK_BUTTON}

Rotate Minute Minus Five
    [Documentation]    หมุนนาฬิกาถอยหลัง 5 นาที
    Wait Until Element Is Visible    ${MINUTES_HEADER}    15s
    Click Element    ${MINUTES_HEADER}
    
    ${now}=     Get Current Date    result_format=%M
    ${minute}=  Convert To Integer    ${now}
    ${minute}=  Evaluate    (${minute}-5)%60
    
    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/time_picker    10s
    ${rect}=    Get Element Rect    id=com.avjindersinghsekhon.minimaltodo:id/time_picker
    
    ${cx}=      Evaluate    ${rect['x']} + ${rect['width']} / 2
    ${cy}=      Evaluate    ${rect['y']} + ${rect['height']} / 2
    ${radius}=  Evaluate    ${rect['width']} * 0.38
    ${degree}=  Evaluate    ${minute} * 6 - 90
    ${rad}=     Evaluate    math.radians(${degree})    modules=math
    ${x}=       Evaluate    int(${cx} + ${radius} * math.cos(${rad}))    modules=math
    ${y}=       Evaluate    int(${cy} + ${radius} * math.sin(${rad}))    modules=math
    
    @{finger}=    Create List    ${x}    ${y}
    @{points}=    Create List    ${finger}
    Tap With Positions    300ms    @{points}

Tap OK Button
    Click Element    ${OK_BUTTON}

Tap Todo Item
    [Arguments]    ${name}
    Click Text    ${name}

Clear Value
    Clear Text    ${TITLE_DESC_INPUT}

# --- Verifications ---
Verify Error Message Past Date
    Wait Until Page Contains    The date you entered is in the past.    5s

Verify Add Todo list Success
    [Arguments]    ${name}
    Wait Until Page Contains    ${name}    10s
    Element Should Contain Text    ${ITEM_LIST_NAME}    ${name}
