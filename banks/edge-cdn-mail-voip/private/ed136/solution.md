```bash
grep -n 'LEGACY_DRIFT_ED136' /etc/squid/conf.d/blob.conf
sed -i 's|LEGACY_DRIFT_ED136|allow_blob|g' /etc/squid/conf.d/blob.conf
cat /etc/squid/conf.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/blob.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
