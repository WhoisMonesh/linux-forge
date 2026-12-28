```bash
grep -n 'LEGACY_DRIFT_S099' /etc/ssh/sshd_config.d/05-empty.conf
sed -i 's|LEGACY_DRIFT_S099|PermitEmptyPasswords no|g' /etc/ssh/sshd_config.d/05-empty.conf
cat /etc/ssh/sshd_config.d/05-empty.conf
```

**Root cause & fix:** The pre-staged file `/etc/ssh/sshd_config.d/05-empty.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_S099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
