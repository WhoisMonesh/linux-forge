```bash
grep -n 'legacy_pkg' /opt/ansible/handlers/restart_vault.yml
sed -i 's|legacy_pkg|restart vault|g' /opt/ansible/handlers/restart_vault.yml
cat /opt/ansible/handlers/restart_vault.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_vault.yml` contained a drifted/misconfigured value (`legacy_pkg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
