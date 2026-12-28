```bash
grep -n 'LEGACY_DRIFT_FI223' /opt/idp/karpenter/fin.yaml
sed -i 's|LEGACY_DRIFT_FI223|name: pool-fin|g' /opt/idp/karpenter/fin.yaml
cat /opt/idp/karpenter/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
