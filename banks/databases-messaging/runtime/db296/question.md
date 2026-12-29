# [On-Call Handoff] Elasticsearch Config: kiosk (elastic)

Previous on-call escalated **Elasticsearch Config: kiosk (elastic)** (`DB296`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/elasticsearch/conf.d/kiosk.yml`
- **Goal:** Ensure **`network.host: 127.0.0.1`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/elasticsearch/conf.d/kiosk.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
