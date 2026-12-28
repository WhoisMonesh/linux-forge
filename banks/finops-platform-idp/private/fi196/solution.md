```bash
grep -n 'LEGACY_DRIFT_FI196' /opt/idp/karpenter/batch.yaml
sed -i 's|LEGACY_DRIFT_FI196|name: pool-batch|g' /opt/idp/karpenter/batch.yaml
cat /opt/idp/karpenter/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
