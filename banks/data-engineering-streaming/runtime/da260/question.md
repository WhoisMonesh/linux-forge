# [On-Call Handoff] Debezium Connector JSON: blob (cdc)

Previous on-call escalated **Debezium Connector JSON: blob (cdc)** (`DA260`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/blob.json`
- **Goal:** Ensure **`cdc-blob`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/blob.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
