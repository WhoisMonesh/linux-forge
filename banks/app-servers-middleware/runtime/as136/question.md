# [Change Request] Gunicorn WSGI Worker: cms (gunicorn)

Production change ticket **CR-3999** requires bringing **`Gunicorn WSGI Worker: cms (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/cms.py`
- **Required state:** Must enforce **`8636`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/cms.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
