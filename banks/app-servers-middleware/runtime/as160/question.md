# [Change Request] Gunicorn WSGI Worker: identity (gunicorn)

Production change ticket **CR-4465** requires bringing **`Gunicorn WSGI Worker: identity (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/identity.py`
- **Required state:** Must enforce **`8660`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/identity.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
