```bash
grep -n 'LEGACY_DRIFT_ED161' /etc/squid/conf.d/fin.conf
sed -i 's|LEGACY_DRIFT_ED161|allow_fin|g' /etc/squid/conf.d/fin.conf
cat /etc/squid/conf.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/fin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
