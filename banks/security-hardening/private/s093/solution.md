```bash
grep -n 'LEGACY_DRIFT_S093' /etc/fail2ban/jail.d/recidive.local
sed -i 's|LEGACY_DRIFT_S093|bantime = 86400|g' /etc/fail2ban/jail.d/recidive.local
cat /etc/fail2ban/jail.d/recidive.local
```

**Root cause & fix:** The pre-staged file `/etc/fail2ban/jail.d/recidive.local` contained a drifted/misconfigured value (`LEGACY_DRIFT_S093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
