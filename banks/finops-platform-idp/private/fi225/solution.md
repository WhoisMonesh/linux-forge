```bash
grep -n 'LEGACY_DRIFT_FI225' /opt/idp/karpenter/flow.yaml
sed -i 's|LEGACY_DRIFT_FI225|name: pool-flow|g' /opt/idp/karpenter/flow.yaml
cat /opt/idp/karpenter/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
