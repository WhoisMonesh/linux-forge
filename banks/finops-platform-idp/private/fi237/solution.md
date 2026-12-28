```bash
grep -n 'LEGACY_DRIFT_FI237' /opt/idp/karpenter/idx.yaml
sed -i 's|LEGACY_DRIFT_FI237|name: pool-idx|g' /opt/idp/karpenter/idx.yaml
cat /opt/idp/karpenter/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
