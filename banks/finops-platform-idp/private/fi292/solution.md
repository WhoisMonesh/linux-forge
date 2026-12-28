```bash
grep -n 'LEGACY_DRIFT_FI292' /opt/idp/finops/gql.yaml
sed -i 's|LEGACY_DRIFT_FI292|team: gql|g' /opt/idp/finops/gql.yaml
cat /opt/idp/finops/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
