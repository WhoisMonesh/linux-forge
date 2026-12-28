```bash
grep -n 'LEGACY_DRIFT_FI226' /opt/idp/karpenter/form.yaml
sed -i 's|LEGACY_DRIFT_FI226|name: pool-form|g' /opt/idp/karpenter/form.yaml
cat /opt/idp/karpenter/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
