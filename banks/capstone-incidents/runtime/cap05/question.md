# [SEV-1] Broken Ansible Control Plane: Config + Inventory + Playbook

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Automated nightlies aborted because the Ansible control-plane config, inventory, and playbook drifted.

**Scope & Acceptance Criteria:**
1. Set `host_key_checking = False` in `/opt/ansible/ansible.cfg`.
2. Fix the inventory group header in `/opt/ansible/hosts.ini` from `web_tier_old` to `[web_tier]`.
3. Remediate `deprecated_pkg` to `nginx` inside `/opt/ansible/site.yml` and pass `ansible-playbook --syntax-check`.
