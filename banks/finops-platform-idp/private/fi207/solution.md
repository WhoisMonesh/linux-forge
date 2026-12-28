```bash
grep -n 'LEGACY_DRIFT_FI207' /opt/idp/karpenter/ci.yaml
sed -i 's|LEGACY_DRIFT_FI207|name: pool-ci|g' /opt/idp/karpenter/ci.yaml
cat /opt/idp/karpenter/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
