# [Compliance Audit Finding] uWSGI App Config: cms (uwsgi)

Internal security & reliability review raised finding **AUD-1748** for **uWSGI App Config: cms (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/cms.ini`
- **Control requirement:** Configuration must explicitly enforce **`8676`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/cms.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
