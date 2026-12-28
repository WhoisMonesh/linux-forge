```bash
grep -n 'LEGACY_DRIFT_FI217' /opt/idp/karpenter/edge.yaml
sed -i 's|LEGACY_DRIFT_FI217|name: pool-edge|g' /opt/idp/karpenter/edge.yaml
cat /opt/idp/karpenter/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
