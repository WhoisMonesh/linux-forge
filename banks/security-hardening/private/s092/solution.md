```bash
grep -n 'insecure_default_opt' /etc/fail2ban/jail.d/nginx-auth.local
sed -i 's|insecure_default_opt|enabled = true|g' /etc/fail2ban/jail.d/nginx-auth.local
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/fail2ban/jail.d/nginx-auth.local` contained a drifted/misconfigured value (`insecure_default_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
