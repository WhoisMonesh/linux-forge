# [On-Call Handoff] Debezium Connector JSON: chat (cdc)

Previous on-call escalated **Debezium Connector JSON: chat (cdc)** (`DA268`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/debezium/chat.json`
- **Goal:** Ensure **`cdc-chat`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/debezium/chat.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
