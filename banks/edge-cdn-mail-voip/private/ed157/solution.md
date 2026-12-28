```bash
grep -n 'LEGACY_DRIFT_ED157' /etc/squid/conf.d/evt.conf
sed -i 's|LEGACY_DRIFT_ED157|allow_evt|g' /etc/squid/conf.d/evt.conf
cat /etc/squid/conf.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/evt.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
