```bash
grep -n 'LEGACY_DRIFT_ED174' /etc/squid/conf.d/iam.conf
sed -i 's|LEGACY_DRIFT_ED174|allow_iam|g' /etc/squid/conf.d/iam.conf
cat /etc/squid/conf.d/iam.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/iam.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
