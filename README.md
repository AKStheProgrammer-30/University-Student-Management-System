# University Student Management System 🎓

A MySQL-based database project simulating real university operations — built to demonstrate practical SQL skills beyond basic queries.

## 📦 Tech Stack
- MySQL 8.0
- MySQL Workbench

## 🗂️ Database Schema
7 interconnected tables:
- `departments` — faculties and their heads
- `students` — enrollment status, department, admission year
- `faculty` — teaching staff and designations
- `courses` — linked to faculty and departments
- `enrollments` — student-course mapping per semester
- `results` — marks and grades per enrollment
- `fee_payments` — fee tracking with payment status

## 📊 Business Queries
| Query | Business Question |
|---|---|
| Fee Defaulters Report | Who owes money this semester? |
| Student GPA Summary | How is each student performing overall? |
| At-Risk Students | Who is likely to fail? |
| Faculty Load Analysis | Which faculty is overloaded? |
| Department Performance | Which dept has the best academic results? |
| Most Enrolled Courses | Which courses are in highest demand? |

## 🔁 Views
- `vw_student_gpa` — reusable GPA summary per student
- `vw_fee_status` — fee collection health across all students

## ⚙️ Stored Procedure
- `GetStudentReport(student_id)` — returns full academic + fee record for any student

## 🚀 How to Run
1. Clone the repo
2. Open MySQL Workbench
3. Run `schema.sql` first
4. Run `data.sql` to insert sample data
5. Run `queries.sql` for business reports
