# [Staging Promotion Blocker] Debezium Connector JSON: meta (cdc)

Release automation paused promotion for **Debezium Connector JSON: meta (cdc)** (`DA310`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/debezium/meta.json`
- **Validation check:** Expects **`cdc-meta`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/debezium/meta.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
