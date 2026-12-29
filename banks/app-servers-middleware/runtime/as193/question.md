# [Compliance Audit Finding] uWSGI App Config: fraud (uwsgi)

Internal security & reliability review raised finding **AUD-6482** for **uWSGI App Config: fraud (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/fraud.ini`
- **Control requirement:** Configuration must explicitly enforce **`8693`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/fraud.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
