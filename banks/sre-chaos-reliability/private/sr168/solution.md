```bash
grep -n 'LEGACY_DRIFT_SR168' /opt/sre/budgets/gql.yaml
sed -i 's|LEGACY_DRIFT_SR168|service: gql|g' /opt/sre/budgets/gql.yaml
cat /opt/sre/budgets/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
