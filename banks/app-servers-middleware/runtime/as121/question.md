# [Change Request] Gunicorn WSGI Worker: accounts (gunicorn)

Production change ticket **CR-2539** requires bringing **`Gunicorn WSGI Worker: accounts (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/accounts.py`
- **Required state:** Must enforce **`8621`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/accounts.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
