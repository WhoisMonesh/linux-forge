# [On-Call Handoff] Debezium Connector JSON: evt (cdc)

Previous on-call escalated **Debezium Connector JSON: evt (cdc)** (`DA281`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/evt.json`
- **Goal:** Ensure **`cdc-evt`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/evt.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
