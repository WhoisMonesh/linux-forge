# [On-Call Handoff] Debezium Connector JSON: crm (cdc)

Previous on-call escalated **Debezium Connector JSON: crm (cdc)** (`DA273`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/crm.json`
- **Goal:** Ensure **`cdc-crm`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/crm.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
