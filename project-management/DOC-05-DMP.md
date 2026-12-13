# DOC-05-DMP: Deployment and Maintenance Plan

| Field | Value |
| :--- | :--- |
| **Document Title** | Deployment and Maintenance Plan |
| **Document ID** | DOC-05-DMP |
| **Version** | 1.0 |
| **Project** | Student Management System (SMS) |
| **Course / Team** | CSE 220 – LogicLabs |
| **Author** | Aarya Upreti |
| **Stakeholder** | Product Owner / College Management |
| **Reviewed By** | [Teammate Name, Role] |
| **Approved By** | Gaman Aryal (Instructor) |
| **Created On** | December 13, 2026 |
| **Last Updated** | December 13, 20216 |
| **Status** | Under Review |
| **Change Description** | Initial version of deployment steps, rollback procedure, and maintenance schedule |

**Project:** Student Management System (SMS)  
**Course:** CSE 220 – Software Engineering (Scrum Group Project)  
**Team Name:** LogicLabs  
**Author:** Aarya Upreti 
**Version:** V-1.0  

---

## 1. Purpose and Scope
This document outlines the deployment strategy, environment setup, release verification, and ongoing maintenance plan for the **Student Management System (SMS)**. It ensures smooth delivery across **V-1.0** (core authentication, student/course management, attendance, and grades) and **V-1.1** (low-attendance alerts, draft grade hiding, PDF/CSV exports, and session timeout handling).

---

## 2. Deployment Environments
| Environment | Purpose | Access Control | Configuration Notes |
| :--- | :--- | :--- | :--- |
| **Development** | Local coding, unit checks, and feature integration on member branches (`aarya_upreti`, etc.) | Team LogicLabs (Members A, B, C) | Local runtime environment, sample/mock academic dataset |
| **Staging / QA** | Pre-release integration testing using `test-cases.xlsx` (TC-01 to TC-32) and `test-matrix.xlsx` | QA Lead (Aarya Upreti) & Scrum Team | Mirrors production database schema and role permissions |
| **Production** | Live campus/institutional deployment for Admin, Faculty, and Student users | System Admin & Authorized End Users | HTTPS enabled, automated daily backups, role-based access control |

---

## 3. Release & Deployment Steps
1. **Code Freeze & Branch Review:** Verify all feature commits follow commit conventions (`[DOC-01-FR]`, `[DOC-02-DSGN]`, `[TEST-01]`) and open Pull Requests into `main` from member branches.
2. **Pre-Deployment QA Gate:** Confirm 100% pass rate on critical test cases (`TC-01` through `TC-32`) in `testing/V-1.0/test-cases.xlsx`.
3. **Database Initialization & Migration:** Deploy relational schema tables (`Users`, `Students`, `Faculty`, `Courses`, `Enrollments`, `Attendance`, `Grades`) and seed initial Admin credentials.
4. **Application Deployment:** Build and deploy the web application package to the production server and configure environment variables (database connection string, session timeout = 30 minutes).
5. **Post-Deployment Smoke Test:** Execute smoke verification (`TC-01` Admin login, `TC-07` Add student, `TC-15` Course enrollment, `TC-28` Role security check) before announcing availability.
6. **Rollback Procedure:** If a critical defect occurs post-release, revert to the previous stable Git release tag (`V-1.0`) and restore the pre-deployment database snapshot within 30 minutes.

---

## 4. Maintenance Plan
### 4.1 Types of Maintenance
* **Corrective Maintenance:** Fixing bugs or validation errors reported by Admins, Faculty, or Students after release (tracked via GitHub Issues / Trello).
* **Adaptive Maintenance:** Updating system configurations to remain compatible with browser updates, server OS patches, and academic calendar changes.
* **Perfective Maintenance:** Adding enhancements in future sprints (such as V-1.1 report exports, automated low-attendance alerts, and performance tuning for peak enrollment periods).
* **Preventive Maintenance:** Conducting routine database indexing, security audits, and dependency updates to prevent downtime.

### 4.2 Backup, Monitoring & Support Schedule
| Activity | Frequency | Responsible Role | Target / SLA |
| :--- | :--- | :--- | :--- |
| **Database Automated Backup** | Daily (12:00 AM) | System Admin / DevOps | Zero data loss; 30-day retention |
| **Application & Error Log Review** | Weekly | Dev / QA Lead (Aarya Upreti) | Identify 403/500 errors or slow queries |
| **Security & Dependency Patching** | Monthly | Dev / QA Lead | Apply critical security patches within 72 hours |
| **Critical Bug Resolution (Severity 1)** | As needed | Team LogicLabs | Hotfix deployed within 24 hours |
| **Minor UI / Enhancement Requests** | Per Sprint | Product Owner & Scrum Team | Prioritized in Product Backlog for V-1.1+ |

## Version History

| Version | Date | Author | What Changed |
| :--- | :--- | :--- | :--- |
| 1.0 | December 13, 2026 | Aarya Upreti | Initial Deployment and Maintenance Plan created for Student Management System |
