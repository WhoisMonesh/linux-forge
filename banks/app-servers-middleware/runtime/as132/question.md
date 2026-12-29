# [Change Request] Gunicorn WSGI Worker: catalog (gunicorn)

Production change ticket **CR-3949** requires bringing **`Gunicorn WSGI Worker: catalog (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/catalog.py`
- **Required state:** Must enforce **`8632`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/catalog.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
