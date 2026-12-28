```bash
grep -n 'LEGACY_DRIFT_S091' /etc/fail2ban/jail.d/sshd.local
sed -i 's|LEGACY_DRIFT_S091|maxretry = 3|g' /etc/fail2ban/jail.d/sshd.local
cat /etc/fail2ban/jail.d/sshd.local
```

**Root cause & fix:** The pre-staged file `/etc/fail2ban/jail.d/sshd.local` contained a drifted/misconfigured value (`LEGACY_DRIFT_S091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
