# [Change Request] Gunicorn WSGI Worker: email (gunicorn)

Production change ticket **CR-9498** requires bringing **`Gunicorn WSGI Worker: email (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/email.py`
- **Required state:** Must enforce **`8643`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/email.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
