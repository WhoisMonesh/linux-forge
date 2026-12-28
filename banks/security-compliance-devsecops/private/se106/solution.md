```bash
grep -n 'LEGACY_DRIFT_SE106' /opt/devsec/kyverno/gql.yaml
sed -i 's|LEGACY_DRIFT_SE106|name: enforce-gql|g' /opt/devsec/kyverno/gql.yaml
cat /opt/devsec/kyverno/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
