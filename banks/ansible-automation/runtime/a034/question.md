# [Staging Promotion Blocker] Ansible: Deploy Grafana Dashboard Playbook

Release automation paused promotion for **Ansible: Deploy Grafana Dashboard Playbook** (`A034`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/ansible/playbooks/install-grafana.yml`
- **Validation check:** Expects **`grafana`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/ansible/playbooks/install-grafana.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
