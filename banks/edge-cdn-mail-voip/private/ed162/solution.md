```bash
grep -n 'LEGACY_DRIFT_ED162' /etc/squid/conf.d/flag.conf
sed -i 's|LEGACY_DRIFT_ED162|allow_flag|g' /etc/squid/conf.d/flag.conf
cat /etc/squid/conf.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/flag.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
