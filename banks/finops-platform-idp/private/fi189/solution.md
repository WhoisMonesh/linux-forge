```bash
grep -n 'LEGACY_DRIFT_FI189' /opt/idp/karpenter/alert.yaml
sed -i 's|LEGACY_DRIFT_FI189|name: pool-alert|g' /opt/idp/karpenter/alert.yaml
cat /opt/idp/karpenter/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
