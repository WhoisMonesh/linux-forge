# [Change Request] uWSGI App Config: forum (uwsgi)

Production change ticket **CR-1016** requires bringing **`uWSGI App Config: forum (uwsgi)`** back into baseline compliance.

- **Target config:** `/etc/uwsgi/apps-available/forum.ini`
- **Required state:** Must enforce **`8692`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/uwsgi/apps-available/forum.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
