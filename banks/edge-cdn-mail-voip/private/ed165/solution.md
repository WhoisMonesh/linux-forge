```bash
grep -n 'LEGACY_DRIFT_ED165' /etc/squid/conf.d/fw.conf
sed -i 's|LEGACY_DRIFT_ED165|allow_fw|g' /etc/squid/conf.d/fw.conf
cat /etc/squid/conf.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/fw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
