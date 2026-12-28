```bash
grep -n 'LEGACY_DRIFT_ED178' /etc/squid/conf.d/inv.conf
sed -i 's|LEGACY_DRIFT_ED178|allow_inv|g' /etc/squid/conf.d/inv.conf
cat /etc/squid/conf.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/inv.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
