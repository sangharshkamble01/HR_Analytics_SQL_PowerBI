# HR Analytics: SQL and Power BI Project

An end-to-end HR analytics project. A MySQL database answers 62 business questions about workforce, salary and project allocation, and a 3-page Power BI dashboard presents the results.

**Tools:** MySQL · SQL (joins, CTEs, window functions, views, stored procedures, triggers, transactions) · Power BI

---

## Business Problem

An HR manager wants clear answers to questions such as:

- Which departments cost the most, and where is pay uneven?
- Who earns above their department's average?
- Which departments are understaffed or depend on a single person?
- Are projects staffed in line with their budgets?

This project answers them with SQL queries and presents them in a dashboard.

## Dataset

A sample dataset created for this project (not real company data).

| Table | Rows | Description |
|---|---|---|
| `department` | 10 | Department name, location, budget, head |
| `employee` | 50 | Personal details, hire date, salary, designation, status, manager |
| `project` | 10 | Project name, client, budget, dates, status |
| `employee_project` | 50 | Which employee works on which project, role and weekly hours |

**Design features:** primary and foreign keys, a self-referencing manager column, CHECK and UNIQUE constraints, and ENUM status fields.

## Database Objects

- **Views:** `EMPLOYEE_OVERVIEW`, `DEPARTMENT_SALARY_ANALYSIS`, `PROJECT_RESOURCE_ANALYSIS`
- **Stored procedures:** `GETEMPLOYEESBYDEPARTMENT`, `GETDEPARTMENTSALARYANALYSIS`
- **Indexes** on employee department and employee-project lookups
- **Trigger:** `TRG_SALARY_HISTORY` logs every salary change into `SALARY_HISTORY`
- **Transactions:** examples using `COMMIT` and `ROLLBACK`

## The 62 Business Questions

All queries are in [`HR_Analytics.sql`](HR_Analytics.sql), grouped into five sections:

| Section | Focus |
|---|---|
| 1. Company Overview | Headcount, average, highest and lowest salary |
| 2. Workforce and Attrition | Employees per department, status, turnover |
| 3. Salary Analysis: Departments | Totals, averages, rankings, salary gaps |
| 4. Salary Analysis: Employees and Rankings | Above-average earners, top N per department, `RANK`, cumulative totals |
| 5. Project Analysis | Budgets, staffing, hours, multi-project employees |

## Key Findings

Based on the sample dataset: 50 employees, 10 departments, total payroll of ₹37.5 lakh and an average salary of ₹75,000.

1. **IT carries the biggest salary cost.** IT has the highest total salary expense (₹7.09 lakh), followed by Business Intelligence (₹6.28 lakh) and Finance (₹4.43 lakh). IT and Business Intelligence are also the largest teams, with 9 employees each.
2. **Five departments pay above the company average:** IT, Finance, Sales, Research & Development and Cyber Security. Human Resources has the lowest average salary (₹57,800).
3. **IT has the widest pay spread.** Salaries range from ₹65,000 to ₹1.2 lakh, a gap of ₹55,000. The top earner is about ₹41,000 above the IT average.
4. **15 of 50 employees earn above their own department's average.** Business Intelligence has the most (5 of its 9 employees).
5. **Two departments have a single employee:** Customer Support and Research & Development. Both depend on one person.
6. **The largest project has the smallest team.** Fraud Detection System has the highest budget (₹25 lakh) but only one assigned employee, while Recruitment Management System has the most people (9).
7. **HR Analytics Dashboard has the most logged working hours** (360 per week combined).

### Recommendations

- Review pay fairness in IT, where the spread is widest, and in Human Resources, where the average is lowest.
- Plan backup coverage for the one-person departments.
- Check whether the Fraud Detection System is under-resourced for its budget.

## Power BI Dashboard

Three pages built on the same database:

1. **Workforce and Business Overview**
2. **Employee Compensation Analysis**
3. **Project Resource and Utilization**

![Page 1](page%201.png)
![Page 2](page%202.png)
![Page 3](page%203.png)

File: [`HR_ANALYTICS.pbix`](HR_ANALYTICS.pbix)

## Limitations

- The data is a small sample (50 employees), so results show how the analysis works, not real company trends.
- All employees are currently active, so the attrition and leave queries return no rows or zeros. The logic is written and ready for data that includes resignations.
- Each employee is assigned to one project, so the queries about employees on multiple projects return no rows on this sample.
- Averages for one-person departments (such as Research & Development) rest on a single salary.

## How to Run

1. Install MySQL 8 or later.
2. Create a database: `CREATE DATABASE hr_analytics; USE hr_analytics;`
3. Run `HR_Analytics.sql`. The script creates the tables, inserts the data, and then runs the questions, views, procedures and trigger.
4. Open `HR_ANALYTICS.pbix` in Power BI Desktop and update the data source if needed.

## Author

**Sangharsh Kamble** · [GitHub](https://github.com/sangharshkamble01)
