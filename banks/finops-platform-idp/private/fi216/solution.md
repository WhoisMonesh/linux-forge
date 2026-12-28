```bash
grep -n 'LEGACY_DRIFT_FI216' /opt/idp/karpenter/docs.yaml
sed -i 's|LEGACY_DRIFT_FI216|name: pool-docs|g' /opt/idp/karpenter/docs.yaml
cat /opt/idp/karpenter/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/docs.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
