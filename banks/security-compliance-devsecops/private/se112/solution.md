```bash
grep -n 'LEGACY_DRIFT_SE112' /opt/devsec/kyverno/iam.yaml
sed -i 's|LEGACY_DRIFT_SE112|name: enforce-iam|g' /opt/devsec/kyverno/iam.yaml
cat /opt/devsec/kyverno/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
