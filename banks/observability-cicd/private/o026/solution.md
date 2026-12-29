```bash
grep -n 'deprecated_alert_val' /opt/logging/sshd-auth.yml
sed -i 's|deprecated_alert_val|name: sshd-auth|g' /opt/logging/sshd-auth.yml
cat /opt/logging/sshd-auth.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/sshd-auth.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
