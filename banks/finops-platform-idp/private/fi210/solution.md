```bash
grep -n 'LEGACY_DRIFT_FI210' /opt/idp/karpenter/core.yaml
sed -i 's|LEGACY_DRIFT_FI210|name: pool-core|g' /opt/idp/karpenter/core.yaml
cat /opt/idp/karpenter/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
