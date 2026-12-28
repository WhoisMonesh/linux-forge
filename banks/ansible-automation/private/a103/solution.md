```bash
grep -n 'LEGACY_DRIFT_A103' /opt/ansible/handlers/reload_systemd.yml
sed -i 's|LEGACY_DRIFT_A103|reload systemd|g' /opt/ansible/handlers/reload_systemd.yml
cat /opt/ansible/handlers/reload_systemd.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/reload_systemd.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
