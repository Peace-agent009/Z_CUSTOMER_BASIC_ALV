Z_CUSTOMER_BASIC_ALV 

 Project Overview

This is a basic SAP ABAP project that demonstrates how to build a simple **ALV (ABAP List Viewer) report** to display customer data.

The report fetches customer details from the SAP table **KNA1** and displays them in an interactive ALV format.

---

 Objective

* Learn ABAP report creation
* Fetch data from database tables
* Display data using ALV
* Apply basic filtering

---

 Business Scenario

A company wants a simple report to:

* View customer list
* Filter customers by country
* Analyze customer distribution

---

 Technologies Used

* ABAP (SAP Backend Development)
* ALV (CL_SALV_TABLE)
* SAP Table: KNA1

---

 Features

* Selection screen (Country filter)
* ALV display
* Column optimization
* Sorting and filtering



 How to Run

1. Open SAP GUI
2. Go to SE38
3. Enter program name: `Z_CUSTOMER_BASIC_ALV`
4. Execute (F8)
5. Enter country (e.g., IN, US)
6. View ALV output



 Output

The report displays:

* Customer Number
* Customer Name
* Country



 Project Structure

Z_CUSTOMER_BASIC_ALV/
│── README.md
│── src/
│   └── z_customer_basic_alv.abap
│── test/
│   └── test_cases.md


 Test Cases

| Input | Expected Output  |
| ----- | ---------------- |
| IN    | Indian customers |
| US    | US customers     |
| Blank | No data          |



 Learning Outcomes

* Basic ABAP syntax
* Internal tables
* SELECT queries
* ALV report generation



 Future Improvements

* Add multiple filters
* Add ALV events
* Export to Excel



 Author

SAP ABAP Backend Developer (Student Project)
