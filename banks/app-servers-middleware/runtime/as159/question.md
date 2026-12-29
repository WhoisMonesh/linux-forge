# [Change Request] Gunicorn WSGI Worker: hr (gunicorn)

Production change ticket **CR-8347** requires bringing **`Gunicorn WSGI Worker: hr (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/hr.py`
- **Required state:** Must enforce **`8659`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/hr.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
