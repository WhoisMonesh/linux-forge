# [On-Call Handoff] Debezium Connector JSON: ci (cdc)

Previous on-call escalated **Debezium Connector JSON: ci (cdc)** (`DA269`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/ci.json`
- **Goal:** Ensure **`cdc-ci`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/ci.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
