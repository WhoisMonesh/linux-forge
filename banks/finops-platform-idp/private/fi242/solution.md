```bash
grep -n 'LEGACY_DRIFT_FI242' /opt/idp/karpenter/key.yaml
sed -i 's|LEGACY_DRIFT_FI242|name: pool-key|g' /opt/idp/karpenter/key.yaml
cat /opt/idp/karpenter/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
