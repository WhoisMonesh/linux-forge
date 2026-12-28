```bash
grep -n 'LEGACY_DRIFT_A057' /opt/ansible/playbooks/patch-os.yml
sed -i 's|LEGACY_DRIFT_A057|upgrade|g' /opt/ansible/playbooks/patch-os.yml
ansible-playbook --syntax-check /opt/ansible/playbooks/patch-os.yml
cat /opt/ansible/playbooks/patch-os.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/playbooks/patch-os.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
