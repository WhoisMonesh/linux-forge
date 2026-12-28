```bash
grep -n 'LEGACY_DRIFT_FI248' /opt/idp/karpenter/meta.yaml
sed -i 's|LEGACY_DRIFT_FI248|name: pool-meta|g' /opt/idp/karpenter/meta.yaml
cat /opt/idp/karpenter/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
