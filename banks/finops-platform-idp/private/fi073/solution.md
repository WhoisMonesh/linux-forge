```bash
grep -n 'LEGACY_DRIFT_FI073' /opt/idp/crossplane/bill.yaml
sed -i 's|LEGACY_DRIFT_FI073|name: bill-db|g' /opt/idp/crossplane/bill.yaml
cat /opt/idp/crossplane/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
