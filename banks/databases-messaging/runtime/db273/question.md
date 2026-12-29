# [On-Call Handoff] Elasticsearch Config: email (elastic)

Previous on-call escalated **Elasticsearch Config: email (elastic)** (`DB273`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/elasticsearch/conf.d/email.yml`
- **Goal:** Ensure **`network.host: 127.0.0.1`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/elasticsearch/conf.d/email.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
