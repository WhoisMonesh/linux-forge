# [Change Request] Gunicorn WSGI Worker: billing (gunicorn)

Production change ticket **CR-9379** requires bringing **`Gunicorn WSGI Worker: billing (gunicorn)`** back into baseline compliance.

- **Target config:** `/etc/gunicorn.d/billing.py`
- **Required state:** Must enforce **`8628`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/gunicorn.d/billing.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
