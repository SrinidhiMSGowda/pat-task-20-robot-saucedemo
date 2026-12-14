# Task 20: Robot Framework suite (SauceDemo)
Doc: https://docs.google.com/document/d/1GTOnRc01Nx7GaYepguDeU4L5xe3aMNENPIo_Ek7l_5E/edit
Site: https://www.saucedemo.com/ (`standard_user` / `secret_sauce`)

Project setup: SeleniumLibrary + BuiltIn, with variables for the URL, credentials and other reusable data. Use keyword-driven design.
Test cases:
1. A valid login lands on the Products page.
2. An invalid login shows an error message.
3. After a valid login, adding a product puts it in the cart.
4. After a valid login, adding several products and opening checkout shows the right items and quantities in the summary.

Comment each keyword. Push the project to a **public** repo.

## Project structure
```
.gitignore
requirements.txt
resources/keywords.robot
resources/variables.robot
tests/saucedemo.robot
```

## Setup & run
```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
robot -d results tests/            # results/report.html, results/log.html
```

## Notes
- TC1-TC4 are the four test cases from the task; TC0 is an extra smoke check.
- Make the GitHub repo **Public**.
