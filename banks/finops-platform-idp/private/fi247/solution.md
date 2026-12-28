```bash
grep -n 'LEGACY_DRIFT_FI247' /opt/idp/karpenter/mesh.yaml
sed -i 's|LEGACY_DRIFT_FI247|name: pool-mesh|g' /opt/idp/karpenter/mesh.yaml
cat /opt/idp/karpenter/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
