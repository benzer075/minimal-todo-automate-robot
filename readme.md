# Minimal-Todo Mobile Application Automation Testing

A comprehensive mobile automation testing project for the **Minimal-Todo** application using **Robot Framework** and **Appium**. This project includes a complete test suite and is integrated with a **Jenkins Pipeline (CI/CD)** for automated execution.

---

## 📋 Test Coverage
The test suite consists of 7 comprehensive test cases covering core functionalities and edge cases:

* **TC_01: Setting Night Mode Success** - Verifies toggling between Night Mode ON and OFF.
* **TC_02: Add Todo Item Without Remind Success** - Tests creating a basic task without a reminder.
* **TC_03: Add Todo Item With Future Date Success** - Verifies task creation with a future scheduled date.
* **TC_04: Add Todo Item With Past Date Fail** - Validates error handling when a user attempts to select a time in the past (includes custom clock rotation logic).
* **TC_05: Edit Todo Item Name Success** - Tests the ability to update an existing task title.
* **TC_06: Add Todo Item Empty Title (Bounce Back)** - Ensures the application correctly handles attempts to save a task with no title.
* **TC_07: Delete Todo Item Success (Swipe)** - Verifies task deletion using the swipe-to-delete gesture (optimized for speed).

---# 🛠️ Tech Stack
* **Language:** Python 3.x
* **Framework:** Robot Framework
* **Library:** AppiumLibrary, DateTime
* **Automation Engine:** Appium (UiAutomator2)
* **Platform:** Android (Emulator)
* **CI/CD:** Jenkins Pipeline

---

## 🚀 Getting Started

### 1. Prerequisites
* Python 3.x installed.
* Appium Server running.
* Android Emulator active (Default Device Name: `emulator-5554`).
* `app-release.apk` placed in the `app/` directory.

### 2. Installation
Install the required libraries using the following command:
```bash
pip install -r requirements.txt

### 3. Run script
robot -d results tests/minimal-todo.robot