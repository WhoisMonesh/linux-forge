```bash
grep -n 'LEGACY_DRIFT_A109' /opt/ansible/handlers/restart_vault.yml
sed -i 's|LEGACY_DRIFT_A109|restart vault|g' /opt/ansible/handlers/restart_vault.yml
cat /opt/ansible/handlers/restart_vault.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_vault.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
