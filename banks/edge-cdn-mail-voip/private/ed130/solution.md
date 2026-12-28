```bash
grep -n 'LEGACY_DRIFT_ED130' /etc/squid/conf.d/arch.conf
sed -i 's|LEGACY_DRIFT_ED130|allow_arch|g' /etc/squid/conf.d/arch.conf
cat /etc/squid/conf.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/arch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
