*** Settings ***
Resource        ../resources/keywords.robot
Test Setup      Open Minimal Todo App
Test Teardown   Close App

*** Test Cases ***
TC_01: Setting Night Mode Success
    [Documentation]    ทดสอบเปิด-ปิด Night Mode
    Navigate to Setting Page
    Toggle Night Mode    Night mode is on
    Toggle Night Mode    Night mode is off

TC_02: Add Todo Item Without Remind Success
    [Documentation]    ทดสอบสร้างรายการแบบปกติ
    Tap Add Item Button
    Input Task Title    ${TASK_TITLE}
    Tap Save Button
    Verify Item Exists    ${TASK_TITLE}

TC_03: Add Todo Item With Future Date Success
    [Documentation]    ทดสอบสร้างรายการแบบมีวันที่ล่วงหน้า
    Tap Add Item Button
    Input Task Title    ${TASK_TITLE}
    Tap Remind Me Switch
    Select Future Date
    Tap Save Button
    Verify Item Exists    ${TASK_TITLE}

TC_04: Add Todo Item With Past Date Fail
    [Documentation]    ทดสอบสร้างรายการแบบมีวันที่ในอดีต
    Navigate To Add Item Page   Title
    Input Title    Team Meeting
    Tap Remind Me Switch Button
    Select Today Date
    Tap Time Edit
    Rotate Minute Minus Five
    Tap OK Button
    Verify Error Message Past Date

TC_05: Edit Todo Item Name Success
    [Documentation]    ทดสอบแก้ไขชื่อรายการ
    Tap Add Item Button
    Input Task Title    ${TASK_TITLE}
    Tap Save Button
    Edit Item Name    ${TASK_TITLE}    ${TASK_EDITED}
    Verify Item Exists    ${TASK_EDITED}

TC_06: Add Todo Item Empty Title
    [Documentation]    ทดสอบกด Save โดยไม่ใส่ชื่อ
    Tap Add Item Button
    Tap Save Button
    Verify Main Page Is Shown

TC_07: Delete Todo Item Success (Swipe)
    [Documentation]    ทดสอบลบรายการด้วยการ Swipe
    Tap Add Item Button
    Input Task Title    TaskToDelete
    Tap Save Button
    Verify Item Exists    TaskToDelete
    Swipe To Delete Item    TaskToDelete
    Verify Item Not Exists    TaskToDelete