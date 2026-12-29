# [On-Call Handoff] Debezium Connector JSON: auto (cdc)

Previous on-call escalated **Debezium Connector JSON: auto (cdc)** (`DA256`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/auto.json`
- **Goal:** Ensure **`cdc-auto`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/auto.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
