# [On-Call Handoff] Debezium Connector JSON: calc (cdc)

Previous on-call escalated **Debezium Connector JSON: calc (cdc)** (`DA264`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/calc.json`
- **Goal:** Ensure **`cdc-calc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/calc.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
