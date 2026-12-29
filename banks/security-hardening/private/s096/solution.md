```bash
grep -n 'insecure_default_opt' /etc/ssh/sshd_config.d/02-idle.conf
sed -i 's|insecure_default_opt|ClientAliveInterval 300|g' /etc/ssh/sshd_config.d/02-idle.conf
cat /etc/ssh/sshd_config.d/02-idle.conf
```

**Root cause & fix:** The pre-staged file `/etc/ssh/sshd_config.d/02-idle.conf` contained a drifted/misconfigured value (`insecure_default_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
