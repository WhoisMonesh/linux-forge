# [On-Call Handoff] Debezium Connector JSON: api (cdc)

Previous on-call escalated **Debezium Connector JSON: api (cdc)** (`DA252`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/api.json`
- **Goal:** Ensure **`cdc-api`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/api.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
