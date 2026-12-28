```bash
grep -n 'LEGACY_DRIFT_ED154' /etc/squid/conf.d/docs.conf
sed -i 's|LEGACY_DRIFT_ED154|allow_docs|g' /etc/squid/conf.d/docs.conf
cat /etc/squid/conf.d/docs.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/docs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
