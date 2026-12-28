```bash
grep -n 'LEGACY_DRIFT_ED158' /etc/squid/conf.d/exp.conf
sed -i 's|LEGACY_DRIFT_ED158|allow_exp|g' /etc/squid/conf.d/exp.conf
cat /etc/squid/conf.d/exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/exp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
