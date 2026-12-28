```bash
grep -n 'LEGACY_DRIFT_ED137' /etc/squid/conf.d/boot.conf
sed -i 's|LEGACY_DRIFT_ED137|allow_boot|g' /etc/squid/conf.d/boot.conf
cat /etc/squid/conf.d/boot.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/boot.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
