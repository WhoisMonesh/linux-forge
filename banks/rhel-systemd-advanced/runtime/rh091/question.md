# [SEV-2 Alert] Systemd .path Unit: dns (path)

Automated health checks flagged **Systemd .path Unit: dns (path)** (`RH091`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-dns.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/dns`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-dns.path` and remediate the faulty directive so **`PathChanged=/opt/watch/dns`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
