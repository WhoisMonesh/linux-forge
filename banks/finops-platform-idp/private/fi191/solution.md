```bash
grep -n 'LEGACY_DRIFT_FI191' /opt/idp/karpenter/app.yaml
sed -i 's|LEGACY_DRIFT_FI191|name: pool-app|g' /opt/idp/karpenter/app.yaml
cat /opt/idp/karpenter/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
