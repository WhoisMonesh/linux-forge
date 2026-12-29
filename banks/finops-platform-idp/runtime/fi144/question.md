# [Staging Promotion Blocker] KEDA ScaledObject: chat (keda)

Release automation paused promotion for **KEDA ScaledObject: chat (keda)** (`FI144`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/idp/keda/chat.yaml`
- **Validation check:** Expects **`name: chat-scale`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/idp/keda/chat.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
