```bash
grep -n 'LEGACY_DRIFT_ED131' /etc/squid/conf.d/auth.conf
sed -i 's|LEGACY_DRIFT_ED131|allow_auth|g' /etc/squid/conf.d/auth.conf
cat /etc/squid/conf.d/auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
