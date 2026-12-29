# [Change Request] uWSGI App Config: assets (uwsgi)

Production change ticket **CR-6320** requires bringing **`uWSGI App Config: assets (uwsgi)`** back into baseline compliance.

- **Target config:** `/etc/uwsgi/apps-available/assets.ini`
- **Required state:** Must enforce **`8665`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/uwsgi/apps-available/assets.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
