# [Change Request] uWSGI App Config: catalog (uwsgi)

Production change ticket **CR-6152** requires bringing **`uWSGI App Config: catalog (uwsgi)`** back into baseline compliance.

- **Target config:** `/etc/uwsgi/apps-available/catalog.ini`
- **Required state:** Must enforce **`8672`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/uwsgi/apps-available/catalog.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
