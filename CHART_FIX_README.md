# Decimal chart fix — final update

Built on the complete P1 Operational Pilot release. Decimal aggregation results now plot as bar, line and pie charts without SQL casts, even when numeric metadata is absent. Tables and CSV exports retain original exact strings. PDF/HTML chart geometry accepts these values too. Non-finite values, blank text and identifier strings are not inferred as numeric series. Pie charts still require nonnegative values and a positive total.

## Update on Windows
Stop the backend, worker and frontend. Extract this release into a new folder. Copy your existing backend/.env and backend/secure_data into the corresponding backend folder to keep accounts and saved work; keep the original as a backup. Do not share those files. Run setup_windows.bat, then START_LOCAL.bat. Use your existing Gemini model/key and pricing configuration. Refresh the browser.

For the region/profit result, choose Pie in the chart selector; no CAST is needed.

## Verification
81 backend tests passed, followed by the additional pie-report regression test (3 decimal regression tests passed). Two frontend regression tests passed. Production frontend build passed. Live Gemini and Windows acceptance were not rerun for this patch.
