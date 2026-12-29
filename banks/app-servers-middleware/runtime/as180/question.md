# [Compliance Audit Finding] uWSGI App Config: data (uwsgi)

Internal security & reliability review raised finding **AUD-4569** for **uWSGI App Config: data (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/data.ini`
- **Control requirement:** Configuration must explicitly enforce **`8680`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/data.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
