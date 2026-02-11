# Credit Approval System

A Dockerized Django REST backend for managing credit approvals, loans, and customer data.

## Features
- **Backend**: Django 4+, Django REST Framework, PostgreSQL.
- **Async Workers**: Celery with Redis for background data ingestion from Excel.
- **Infrastructure**: Fully Dockerized with Docker Compose.
- **Logic**: Compound interest EMI calculation and credit scoring.

## System Architecture
- `apps/`: Modular Django applications (Customers, Loans, Eligibility).
- `services/`: Business logic layer (Ingestion, Scoring).
- `workers/`: Celery task definitions.
- `utils/`: Reusable utilities (EMI calculator).
- `frontend/`: Optional React UI (not required for backend assignment).

## Quick Start
1. Ensure Docker and Docker Compose are installed.
2. Place `customer_data.xlsx` and `loan_data.xlsx` in the `/data/` directory.
3. Run backend services:
   ```bash
   docker-compose up --build
   ```
4. (Optional) Start frontend as a profile:
   ```bash
   docker-compose --profile frontend up --build
   ```
5. (Optional) Manually trigger data ingestion if not already processed:
   ```bash
   docker-compose exec web python manage.py ingest_data
   ```
6. API documentation (Swagger) usually available at `http://localhost:8000/admin/`.

## APIs
- `POST /register`: Register a new customer.
- `POST /check-eligibility`: Check loan eligibility.
- `POST /create-loan`: Create a new loan.
- `GET /view-loan/{loan_id}`: View specific loan details.
- `GET /view-loans/{customer_id}`: View all loans for a customer.

## Logic: Credit Score
The system computes a credit score (0-100) based on:
1. Past loans paid on time (Repayment ratio).
2. Number of total loans taken.
3. Recent loan activity (current year).
4. Total approved volume relative to limit.

Interest rates are automatically adjusted based on the credit score slab.
- Score > 50: As requested.
- 50 > Score > 30: Min 12%.
- 30 > Score > 10: Min 16%.
- Score < 10: Automatic Rejection.
