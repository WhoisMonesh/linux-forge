# [Change Request] Gunicorn WSGI Worker: downloads (gunicorn)

Production change ticket **CR-1990** requires bringing **`Gunicorn WSGI Worker: downloads (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/downloads.py`
- **Required state:** Must enforce **`8642`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/downloads.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
