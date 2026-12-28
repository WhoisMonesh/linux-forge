```bash
grep -n 'LEGACY_DRIFT_ED181' /etc/squid/conf.d/kiosk.conf
sed -i 's|LEGACY_DRIFT_ED181|allow_kiosk|g' /etc/squid/conf.d/kiosk.conf
cat /etc/squid/conf.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
