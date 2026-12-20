# Security operating boundaries

Use synthetic data until the deployment acceptance checks in docs/P0_CONTROLS.md are signed off. No default users, public signup, automatic migration, implicit AI sharing, or unrestricted external database destinations exist. A local .env is created by manage.py init and must never be committed or shared.

Report suspected vulnerabilities privately to the project owner. Do not include customer data, passwords, provider keys or complete query results in public issues. Include affected version, request ID and a minimal synthetic reproduction. The organization administrator manages local membership and grants; deployment administrators control identity-provider configuration, key/certificate files and network allowlists. Service operators remain trusted and must be restricted/audited by infrastructure controls.

For compromise, follow the containment and recovery steps in docs/P0_CONTROLS.md. Preserve external logs before restoration. Independent penetration testing and customer security review remain required before sensitive real-world use.
