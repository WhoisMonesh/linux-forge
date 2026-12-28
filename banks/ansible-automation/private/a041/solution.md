```bash
grep -n 'LEGACY_DRIFT_A041' /opt/ansible/playbooks/install-tmux.yml
sed -i 's|LEGACY_DRIFT_A041|tmux|g' /opt/ansible/playbooks/install-tmux.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/install-tmux.yml
cat /opt/ansible/playbooks/install-tmux.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/install-tmux.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
