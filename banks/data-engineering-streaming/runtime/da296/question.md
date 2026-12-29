# [On-Call Handoff] Debezium Connector JSON: hook (cdc)

Previous on-call escalated **Debezium Connector JSON: hook (cdc)** (`DA296`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/hook.json`
- **Goal:** Ensure **`cdc-hook`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/hook.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
