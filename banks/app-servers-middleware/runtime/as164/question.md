# [Change Request] uWSGI App Config: api (uwsgi)

Production change ticket **CR-8678** requires bringing **`uWSGI App Config: api (uwsgi)`** back into baseline compliance.

- **Target config:** `/etc/uwsgi/apps-available/api.ini`
- **Required state:** Must enforce **`8664`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/uwsgi/apps-available/api.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
