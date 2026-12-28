```bash
grep -n 'LEGACY_DRIFT_A060' /opt/ansible/playbooks/setup-swap.yml
sed -i 's|LEGACY_DRIFT_A060|mkswap|g' /opt/ansible/playbooks/setup-swap.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/setup-swap.yml
cat /opt/ansible/playbooks/setup-swap.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/setup-swap.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
