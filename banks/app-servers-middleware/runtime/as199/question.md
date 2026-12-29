# [Compliance Audit Finding] uWSGI App Config: hr (uwsgi)

Internal security & reliability review raised finding **AUD-8135** for **uWSGI App Config: hr (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/hr.ini`
- **Control requirement:** Configuration must explicitly enforce **`8699`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/hr.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
