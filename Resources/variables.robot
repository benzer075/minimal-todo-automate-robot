*** Variables ***
# --- Server Config ---
${REMOTE_URL}          http://127.0.0.1:4723
${PLATFORM}            Android
${DEVICE_NAME}         emulator-5554
${AUTOMATION_NAME}     UiAutomator2

# --- App Config ---
${APP}                 ${CURDIR}${/}..${/}app${/}app-release.apk
${APP_PACKAGE}         com.avjindersinghsekhon.minimaltodo
${APP_ACTIVITY}        com.example.avjindersinghsekhon.toodle.MainActivity

# --- Test Data ---
${TASK_TITLE}          Team Meeting
${TASK_EDITED}         Team Party
${ERROR_MSG_PAST}      The date you entered is in the past.

# --- Locators ---
${ADD_ITEM_BUTTON}        id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
${SAVE_TODO_BTN}          id=com.avjindersinghsekhon.minimaltodo:id/makeToDoFloatingActionButton
${MORE_OPTIONS_BUTTON}    accessibility_id=More options
${SETTING_OPTION}         xpath=//*[@resource-id='com.avjindersinghsekhon.minimaltodo:id/title' and @text='Settings']
${NIGHT_MODE_CHECKBOX}    id=android:id/checkbox
${BACK_BUTTON}            accessibility_id=Navigate up

${TITLE_DESC_INPUT}       id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText
${REMIND_ME_SWITCH}       id=com.avjindersinghsekhon.minimaltodo:id/toDoHasDateSwitchCompat
${DATE_INPUT}             id=com.avjindersinghsekhon.minimaltodo:id/newTodoDateEditText
${TIME_INPUT}             id=com.avjindersinghsekhon.minimaltodo:id/newTodoTimeEditText
${MINUTES_HEADER}         id=com.avjindersinghsekhon.minimaltodo:id/minutes
${OK_BUTTON}              id=com.avjindersinghsekhon.minimaltodo:id/ok
${ITEM_LIST}              id=com.avjindersinghsekhon.minimaltodo:id/listItemLinearLayout
${ITEM_LIST_NAME}         id=com.avjindersinghsekhon.minimaltodo:id/toDoListItemTextview
${REMIND_ME_BUTTON}       id=com.avjindersinghsekhon.minimaltodo:id/toDoHasDateSwitchCompat
${TITLE_TEXT}             id=com.avjindersinghsekhon.minimaltodo:id/toDoCustomTextInput