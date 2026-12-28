```bash
grep -n 'LEGACY_DRIFT_ED177' /etc/squid/conf.d/ing.conf
sed -i 's|LEGACY_DRIFT_ED177|allow_ing|g' /etc/squid/conf.d/ing.conf
cat /etc/squid/conf.d/ing.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/ing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
