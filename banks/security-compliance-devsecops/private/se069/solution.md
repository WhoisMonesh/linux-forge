```bash
grep -n 'LEGACY_DRIFT_SE069' /opt/devsec/kyverno/auth.yaml
sed -i 's|LEGACY_DRIFT_SE069|name: enforce-auth|g' /opt/devsec/kyverno/auth.yaml
cat /opt/devsec/kyverno/auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
