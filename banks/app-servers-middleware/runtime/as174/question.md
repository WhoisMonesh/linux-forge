# [Compliance Audit Finding] uWSGI App Config: chat (uwsgi)

Internal security & reliability review raised finding **AUD-9871** for **uWSGI App Config: chat (uwsgi)**.

- **Evidence path:** `/etc/uwsgi/apps-available/chat.ini`
- **Control requirement:** Configuration must explicitly enforce **`8674`**.

**Acceptance Criteria:**
- Audit `/etc/uwsgi/apps-available/chat.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
