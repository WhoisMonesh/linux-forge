```bash
grep -n 'LEGACY_DRIFT_FI193' /opt/idp/karpenter/auth.yaml
sed -i 's|LEGACY_DRIFT_FI193|name: pool-auth|g' /opt/idp/karpenter/auth.yaml
cat /opt/idp/karpenter/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
