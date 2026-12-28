```bash
grep -n 'LEGACY_DRIFT_FI238' /opt/idp/karpenter/img.yaml
sed -i 's|LEGACY_DRIFT_FI238|name: pool-img|g' /opt/idp/karpenter/img.yaml
cat /opt/idp/karpenter/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
