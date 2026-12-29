# [Change Request] Gunicorn WSGI Worker: crm (gunicorn)

Production change ticket **CR-1451** requires bringing **`Gunicorn WSGI Worker: crm (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/crm.py`
- **Required state:** Must enforce **`8638`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/crm.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
