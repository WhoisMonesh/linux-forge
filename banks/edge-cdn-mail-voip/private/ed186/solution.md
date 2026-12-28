```bash
grep -n 'LEGACY_DRIFT_ED186' /etc/squid/conf.d/meta.conf
sed -i 's|LEGACY_DRIFT_ED186|allow_meta|g' /etc/squid/conf.d/meta.conf
cat /etc/squid/conf.d/meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/meta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
