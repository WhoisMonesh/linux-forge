```bash
grep -n 'insecure_default_opt' /etc/fail2ban/jail.d/sshd.local
sed -i 's|insecure_default_opt|maxretry = 3|g' /etc/fail2ban/jail.d/sshd.local
cat /etc/fail2ban/jail.d/sshd.local
```

**Root cause & fix:** The pre-staged file `/etc/fail2ban/jail.d/sshd.local` contained a drifted/misconfigured value (`insecure_default_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
