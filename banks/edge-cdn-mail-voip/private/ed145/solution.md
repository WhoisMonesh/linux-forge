```bash
grep -n 'LEGACY_DRIFT_ED145' /etc/squid/conf.d/ci.conf
sed -i 's|LEGACY_DRIFT_ED145|allow_ci|g' /etc/squid/conf.d/ci.conf
cat /etc/squid/conf.d/ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/ci.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
