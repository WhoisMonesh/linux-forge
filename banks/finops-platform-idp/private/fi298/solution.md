```bash
grep -n 'LEGACY_DRIFT_FI298' /opt/idp/finops/iam.yaml
sed -i 's|LEGACY_DRIFT_FI298|team: iam|g' /opt/idp/finops/iam.yaml
cat /opt/idp/finops/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
