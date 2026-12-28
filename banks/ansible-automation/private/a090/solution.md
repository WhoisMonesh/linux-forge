```bash
grep -n 'LEGACY_DRIFT_A090' /opt/ansible/handlers/restart_sshd.yml
sed -i 's|LEGACY_DRIFT_A090|restart sshd|g' /opt/ansible/handlers/restart_sshd.yml
cat /opt/ansible/handlers/restart_sshd.yml
```

**Root cause & fix:** The pre-staged file `/opt/ansible/handlers/restart_sshd.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_A090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
