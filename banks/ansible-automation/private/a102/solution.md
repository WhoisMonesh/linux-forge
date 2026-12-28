```bash
grep -n 'LEGACY_DRIFT_A102' /opt/ansible/handlers/reload_ufw.yml
sed -i 's|LEGACY_DRIFT_A102|reload ufw|g' /opt/ansible/handlers/reload_ufw.yml
cat /opt/ansible/handlers/reload_ufw.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/reload_ufw.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
