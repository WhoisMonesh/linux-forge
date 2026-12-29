# [Compliance Audit Finding] uWSGI App Config: accounts (uwsgi)

Internal security & reliability review raised finding **AUD-6428** for **uWSGI App Config: accounts (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/accounts.ini`
- **Control requirement:** Configuration must explicitly enforce **`8661`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/accounts.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
