# [SEV-2 Alert] Daily GeoIP DB Update Cron

Automated health checks flagged **Daily GeoIP DB Update Cron** (`M098`) after a routine config audit.

- **Affected file:** `/etc/cron.d/geoip-update`
- **Symptom:** Service compliance verification failed because the expected setting **`45 3 * * * root /usr/local/bin/geoip-update.sh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/cron.d/geoip-update` and remediate the faulty directive so **`45 3 * * * root /usr/local/bin/geoip-update.sh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
