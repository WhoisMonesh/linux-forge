# [On-Call Handoff] Redis Hardening: links (redis)

Previous on-call escalated **Redis Hardening: links (redis)** (`DB149`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/redis/conf.d/links.conf`
- **Goal:** Ensure **`bind 127.0.0.1`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/redis/conf.d/links.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
