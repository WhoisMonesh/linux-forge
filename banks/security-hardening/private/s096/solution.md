```bash
grep -n 'LEGACY_DRIFT_S096' /etc/ssh/sshd_config.d/02-idle.conf
sed -i 's|LEGACY_DRIFT_S096|ClientAliveInterval 300|g' /etc/ssh/sshd_config.d/02-idle.conf
cat /etc/ssh/sshd_config.d/02-idle.conf
```

**Root cause & fix:** The pre-staged file `/etc/ssh/sshd_config.d/02-idle.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_S096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
