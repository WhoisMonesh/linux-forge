```bash
grep -n 'LEGACY_DRIFT_FI220' /opt/idp/karpenter/exp.yaml
sed -i 's|LEGACY_DRIFT_FI220|name: pool-exp|g' /opt/idp/karpenter/exp.yaml
cat /opt/idp/karpenter/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
