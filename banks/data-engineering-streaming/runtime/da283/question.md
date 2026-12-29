# [On-Call Handoff] Debezium Connector JSON: fed (cdc)

Previous on-call escalated **Debezium Connector JSON: fed (cdc)** (`DA283`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/fed.json`
- **Goal:** Ensure **`cdc-fed`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/fed.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
