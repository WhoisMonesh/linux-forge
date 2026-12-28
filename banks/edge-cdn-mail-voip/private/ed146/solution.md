```bash
grep -n 'LEGACY_DRIFT_ED146' /etc/squid/conf.d/cli.conf
sed -i 's|LEGACY_DRIFT_ED146|allow_cli|g' /etc/squid/conf.d/cli.conf
cat /etc/squid/conf.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/cli.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
