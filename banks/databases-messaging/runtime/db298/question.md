# [On-Call Handoff] Elasticsearch Config: legal (elastic)

Previous on-call escalated **Elasticsearch Config: legal (elastic)** (`DB298`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/elasticsearch/conf.d/legal.yml`
- **Goal:** Ensure **`network.host: 127.0.0.1`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/elasticsearch/conf.d/legal.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
