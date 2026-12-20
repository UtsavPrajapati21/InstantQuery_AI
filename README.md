# InstantQuery AI

A full-stack data analysis workspace that turns natural-language questions into validated, read-only SQL, interactive charts, and downloadable reports.

Built as a La Roche University capstone project. This repository contains the final chart-fix release, including protected workspace controls and durable queued analysis.

## Features

- CSV upload, immutable dataset storage and automatic schema extraction.
- Natural-language questions and conversational follow-ups using Gemini.
- Reviewable SQL, results tables, explanations and supporting investigations.
- Bar, line and pie charts, including exact decimal aggregation results.
- Saved conversations and PDF, HTML and CSV reports.
- User authentication, organization isolation and dataset/export permissions.
- SQL policy validation and bounded read-only execution.
- Durable jobs, cancellation, progress, idempotency and estimated usage budgets.
- PostgreSQL/MySQL connection adapters with restricted destination configuration.

## Technology

| Layer | Tools |
| --- | --- |
| Frontend | React, Vite, Recharts |
| Backend | Python, FastAPI, SQLAlchemy |
| Storage | SQLite; PostgreSQL/MySQL adapters |
| AI | Gemini API |
| Reports | ReportLab, HTML, CSV |
| Verification | Python unittest, Node test runner, GitHub Actions |

## Start locally on Windows

Prerequisites: Python 3.12 and Node.js 22.12 or newer.

1. Clone/download the repository and open its root folder.
2. Run `SETUP_WINDOWS.bat`. Follow the prompts to initialize local configuration and provision an administrator account.
3. Run `START_LOCAL.bat`. Keep the API, analysis worker and frontend terminals open.
4. Open the frontend URL shown in the terminal and sign in with the provisioned account.
5. Upload a synthetic CSV from `sample_data/` and try a manual SQL query or approved AI question.

There are no default credentials or public signup. If setup did not provision an administrator, run `backend/.venv/Scripts/python.exe backend/manage.py add-admin` from the repository root.

## Start locally on Linux/macOS

```bash
cd backend
python3.12 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt -r requirements-dev.txt
python manage.py init
python manage.py add-admin
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
```

In a second terminal, activate the same backend environment and run `python worker.py` from `backend/`. In a third terminal:

```bash
cd frontend
npm ci
npm run dev
```

`manage.py init` creates unique local secrets. Do not copy `.env.example` over an existing `.env`, regenerate secrets during an upgrade, or commit local configuration.

## Configure AI

Manual SQL works without Gemini. Queued AI requires a valid provider key, an explicitly selected model, administrator/data-sharing approval and input/output token cost estimates. Set the following locally in `backend/.env`:

```dotenv
GEMINI_API_KEY=your_private_key
GEMINI_MODEL=your_approved_model
IQ_AI_INPUT_USD_PER_MILLION=your_numeric_input_rate
IQ_AI_OUTPUT_USD_PER_MILLION=your_numeric_output_rate
```

Replace the placeholders using your model's applicable current prices, then restart the API and worker. Estimates are application budget controls, not guaranteed provider billing amounts. Never place API keys in frontend code or public issues.

## Run checks

From `backend/`, with the environment activated:

```bash
python -m unittest discover -s tests -v
python -m validation.evaluate --output validation_results/acceptance.json
```

From `frontend/`:

```bash
node --test tests/visualization.test.js
npm ci
npm run build
```

The shipped verification records document previous runs: P1 had 79 passing backend tests; the decimal fix had an 81-test suite pass and an additional pie-report regression pass separately. Two frontend decimal regression tests and the production build passed. These are historical records, not a new test run made while preparing this repository. Reference evaluation passed 17 cases and skipped 3 live-only semantic cases; it is not a live Gemini accuracy claim.

## Repository structure

```text
backend/       API, security, services, worker and automated tests
frontend/      React workspace and chart tests
sample_data/   Synthetic example CSV files
docs/          Design, access controls, setup and operational guidance
deploy/        Deployment templates requiring environment-specific review
verification/ Historical verification evidence
```

See [local setup](docs/LOCAL_SETUP.md), [P1 controls](docs/P1_CONTROLS.md), [chart fix notes](CHART_FIX_README.md), [security guidance](SECURITY.md) and [GitHub upload instructions](GITHUB_UPLOAD.md).

## Team

- **Utsav R. Prajapati** - Team lead, backend/database and frontend implementation.
- **Sameer Sharma** - AI and natural-language processing responsibilities.
- **Jason DiMarco** - Original frontend assignment.

## Scope and limitations

This is a protected, single-node academic pilot. It is not security-certified, highly available or approved for sensitive healthcare/payment data. Live database, production identity, customer-specific AI accuracy, Windows acceptance and participant usability require separate validation. External database adapters being implemented does not mean they have passed customer-server acceptance.

No license has been selected for this team repository. Publication does not by itself grant an open-source license; agree on licensing with the team before adding a LICENSE file.
