```bash
grep -n 'LEGACY_DRIFT_FI234' /opt/idp/karpenter/hook.yaml
sed -i 's|LEGACY_DRIFT_FI234|name: pool-hook|g' /opt/idp/karpenter/hook.yaml
cat /opt/idp/karpenter/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
