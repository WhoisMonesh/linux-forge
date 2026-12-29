# [Change Request] Nightly Staging Shutdown Cron

Production change ticket **CR-4368** requires bringing **`Nightly Staging Shutdown Cron`** back into baseline compliance.

- **Target config:** `/etc/cron.d/staging-stop`
- **Required state:** Must enforce **`0 22 * * * root /usr/local/bin/staging-stop.sh`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/cron.d/staging-stop` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
