# [Compliance Audit Finding] Gunicorn WSGI Worker: files (gunicorn)

Internal security & reliability review raised finding **AUD-3855** for **Gunicorn WSGI Worker: files (gunicorn)**.

- **Evidence path:** `/etc/gunicorn.d/files.py`
- **Control requirement:** Configuration must explicitly enforce **`8648`**.

**Acceptance Criteria:**
- Audit `/etc/gunicorn.d/files.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
