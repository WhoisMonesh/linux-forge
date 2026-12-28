```bash
grep -n 'LEGACY_DRIFT_FI198' /opt/idp/karpenter/blob.yaml
sed -i 's|LEGACY_DRIFT_FI198|name: pool-blob|g' /opt/idp/karpenter/blob.yaml
cat /opt/idp/karpenter/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
