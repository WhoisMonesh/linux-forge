```bash
grep -n 'LEGACY_DRIFT_FI222' /opt/idp/karpenter/file.yaml
sed -i 's|LEGACY_DRIFT_FI222|name: pool-file|g' /opt/idp/karpenter/file.yaml
cat /opt/idp/karpenter/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
