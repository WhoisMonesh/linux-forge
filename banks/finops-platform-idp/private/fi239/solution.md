```bash
grep -n 'LEGACY_DRIFT_FI239' /opt/idp/karpenter/ing.yaml
sed -i 's|LEGACY_DRIFT_FI239|name: pool-ing|g' /opt/idp/karpenter/ing.yaml
cat /opt/idp/karpenter/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
