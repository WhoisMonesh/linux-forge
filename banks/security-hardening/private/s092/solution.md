```bash
grep -n 'LEGACY_DRIFT_S092' /etc/fail2ban/jail.d/nginx-auth.local
sed -i 's|LEGACY_DRIFT_S092|enabled = true|g' /etc/fail2ban/jail.d/nginx-auth.local
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/fail2ban/jail.d/nginx-auth.local` contained a drifted/misconfigured value (`LEGACY_DRIFT_S092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
