# [On-Call Handoff] Redis Hardening: forms (redis)

Previous on-call escalated **Redis Hardening: forms (redis)** (`DB131`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/redis/conf.d/forms.conf`
- **Goal:** Ensure **`bind 127.0.0.1`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/redis/conf.d/forms.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
