# [Compliance Audit Finding] uWSGI App Config: identity (uwsgi)

Internal security & reliability review raised finding **AUD-2411** for **uWSGI App Config: identity (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/identity.ini`
- **Control requirement:** Configuration must explicitly enforce **`8700`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/identity.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
