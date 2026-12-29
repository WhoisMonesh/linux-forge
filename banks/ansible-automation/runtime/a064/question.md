# [On-Call Handoff] Vault/Vars Config for Role redis_cluster

Previous on-call escalated **Vault/Vars Config for Role redis_cluster** (`A064`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/group_vars/redis_cluster.yml`
- **Goal:** Ensure **`role_name: redis_cluster`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/group_vars/redis_cluster.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
