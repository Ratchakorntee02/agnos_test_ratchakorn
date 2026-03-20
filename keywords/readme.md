Automate Testing (Robot Framework)
Project is an automated testing suite built using Robot Framework with SeleniumLibrary.

Tech Stack 
- Robot Framework
- SeleniumLibrary
- Google Chrome

Project Structure
agnostest
    agnos_tests
        login.robot
        valid_login.robot
    keywords
        readme.md
requirement.txt

Structure Explanation
agnostest: This folder contains test-related filed and automation logic

- login.robot: Contains reusable keywords for automation (e.g., clicking elements, handling menus)
- valid_login.robot: Main test cases such as login, navigation, download, and logout

keywords
- readme.md: Documentation for keywords or additional notes about automation implementation

requirements.txt: Contains all required dependencies (e.g., Robot Framework, SeleniumLibrary)

Test Scenarios
- Input email and password
- Login using Sign In
- Redirect to main page after successful login
- Download data
- Navigate between tabs (Open, In Progress, Complete)
- Logout

Limitations
The following features are not yet covered:
- Date
- Channel
- Search

Run Test
robot agnos_tests

Notes 
- Tests are executed using Chrome browser
- Some elements are located using XPath due to the absence of unique identifiers (e.g., id or stable attributes)
- As I am still developing my skills in automation testing, some elements were challenging to locate reliably
- Certain locator attempts were removed to keep the tests stable and maintainable