```bash
grep -n 'LEGACY_DRIFT_FI230' /opt/idp/karpenter/gql.yaml
sed -i 's|LEGACY_DRIFT_FI230|name: pool-gql|g' /opt/idp/karpenter/gql.yaml
cat /opt/idp/karpenter/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
