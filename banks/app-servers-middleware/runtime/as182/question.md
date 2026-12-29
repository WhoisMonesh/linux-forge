# [Compliance Audit Finding] uWSGI App Config: downloads (uwsgi)

Internal security & reliability review raised finding **AUD-4312** for **uWSGI App Config: downloads (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/downloads.ini`
- **Control requirement:** Configuration must explicitly enforce **`8682`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/downloads.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
