# [Change Request] uWSGI App Config: graphql (uwsgi)

Production change ticket **CR-1566** requires bringing **`uWSGI App Config: graphql (uwsgi)`** back into baseline compliance.

- **Target config:** `/etc/uwsgi/apps-available/graphql.ini`
- **Required state:** Must enforce **`8696`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/uwsgi/apps-available/graphql.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
