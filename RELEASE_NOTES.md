# P1 operational pilot release

Adds durable authenticated jobs, process worker, stages/cancellation, idempotency, conversation locks, permissions rechecks, overall deadlines, interruption handling, restored-job no-replay, usage and conservative cost estimates, admin limits, activity UI and redacted diagnostics. Includes customer-editable reference/live evaluation, a real subprocess load probe and participant/support runbooks.

P0 storage and account formats remain compatible; retain existing .env and secure_data. New AI pricing settings and a running worker are required for queued AI use. /api/questions/ask now returns 202; integrations must poll the job. Synchronous manual SQL and approved metrics remain available with P0 controls.

No live customer/provider/database/IdP, Windows, deployment certification or support SLA is claimed.
