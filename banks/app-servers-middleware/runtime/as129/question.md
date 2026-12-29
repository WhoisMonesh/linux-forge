# [Compliance Audit Finding] Gunicorn WSGI Worker: blog (gunicorn)

Internal security & reliability review raised finding **AUD-6432** for **Gunicorn WSGI Worker: blog (gunicorn)**.

- **Evidence path:** `/etc/gunicorn.d/blog.py`
- **Control requirement:** Configuration must explicitly enforce **`8629`**.

**Acceptance Criteria:**
- Audit `/etc/gunicorn.d/blog.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
