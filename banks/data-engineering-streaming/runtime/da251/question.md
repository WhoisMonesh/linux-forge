# [On-Call Handoff] Debezium Connector JSON: alert (cdc)

Previous on-call escalated **Debezium Connector JSON: alert (cdc)** (`DA251`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/alert.json`
- **Goal:** Ensure **`cdc-alert`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/alert.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
