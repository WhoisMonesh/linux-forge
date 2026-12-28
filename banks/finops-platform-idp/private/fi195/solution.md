```bash
grep -n 'LEGACY_DRIFT_FI195' /opt/idp/karpenter/bak.yaml
sed -i 's|LEGACY_DRIFT_FI195|name: pool-bak|g' /opt/idp/karpenter/bak.yaml
cat /opt/idp/karpenter/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
