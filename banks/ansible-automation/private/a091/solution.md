```bash
grep -n 'LEGACY_DRIFT_A091' /opt/ansible/handlers/reload_sshd.yml
sed -i 's|LEGACY_DRIFT_A091|reload sshd|g' /opt/ansible/handlers/reload_sshd.yml
cat /opt/ansible/handlers/reload_sshd.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/reload_sshd.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
