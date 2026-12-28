```bash
grep -n 'LEGACY_DRIFT_ED160' /etc/squid/conf.d/file.conf
sed -i 's|LEGACY_DRIFT_ED160|allow_file|g' /etc/squid/conf.d/file.conf
cat /etc/squid/conf.d/file.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/file.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
