```bash
grep -n 'LEGACY_DRIFT_FI249' /opt/idp/finops/acct.yaml
sed -i 's|LEGACY_DRIFT_FI249|team: acct|g' /opt/idp/finops/acct.yaml
cat /opt/idp/finops/acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/acct.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
