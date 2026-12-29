# [Compliance Audit Finding] Gunicorn WSGI Worker: geo (gunicorn)

Internal security & reliability review raised finding **AUD-7179** for **Gunicorn WSGI Worker: geo (gunicorn)**.

- **Evidence path:** `/etc/gunicorn.d/geo.py`
- **Control requirement:** Configuration must explicitly enforce **`8655`**.

**Acceptance Criteria:**
- Audit `/etc/gunicorn.d/geo.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
