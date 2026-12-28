```bash
grep -n 'LEGACY_DRIFT_FI276' /opt/idp/finops/db.yaml
sed -i 's|LEGACY_DRIFT_FI276|team: db|g' /opt/idp/finops/db.yaml
cat /opt/idp/finops/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
