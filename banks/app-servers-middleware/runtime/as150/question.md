# [Compliance Audit Finding] Gunicorn WSGI Worker: flags (gunicorn)

Internal security & reliability review raised finding **AUD-3611** for **Gunicorn WSGI Worker: flags (gunicorn)**.

- **Evidence path:** `/etc/gunicorn.d/flags.py`
- **Control requirement:** Configuration must explicitly enforce **`8650`**.

**Acceptance Criteria:**
- Audit `/etc/gunicorn.d/flags.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
