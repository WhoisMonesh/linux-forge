```bash
grep -n 'LEGACY_DRIFT_FI259' /opt/idp/finops/bill.yaml
sed -i 's|LEGACY_DRIFT_FI259|team: bill|g' /opt/idp/finops/bill.yaml
cat /opt/idp/finops/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
