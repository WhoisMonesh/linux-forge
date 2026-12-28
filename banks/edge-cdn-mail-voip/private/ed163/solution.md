```bash
grep -n 'LEGACY_DRIFT_ED163' /etc/squid/conf.d/flow.conf
sed -i 's|LEGACY_DRIFT_ED163|allow_flow|g' /etc/squid/conf.d/flow.conf
cat /etc/squid/conf.d/flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/flow.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
