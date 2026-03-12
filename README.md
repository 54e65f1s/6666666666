# Graduate Exam Result Query System

This sample project demonstrates a simple classic ASP website for querying graduate re-test results. The site includes:

- `index.asp` – home page with navigation links
- `login.asp` – login page for candidates and administrators
- `candidate.asp` – personal score query page
- `admin.asp` – backend page listing all candidate scores
- `questions.asp` – displays general exam questions
- `background.html` – shows the default background style

User accounts and result data are stored in separate `*.accdb` files. The sample uses `users.accdb` for login information and `results.accdb` for results/questions data. These database files are provided empty as placeholders.

To run the site, deploy the files under `asp_app/` to an IIS server with support for classic ASP and ensure the Microsoft ACE OLEDB provider is installed for Access database connectivity.
