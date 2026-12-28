```bash
grep -n 'LEGACY_DRIFT_FI205' /opt/idp/karpenter/cert.yaml
sed -i 's|LEGACY_DRIFT_FI205|name: pool-cert|g' /opt/idp/karpenter/cert.yaml
cat /opt/idp/karpenter/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
