```bash
grep -n 'LEGACY_DRIFT_SE087' /opt/devsec/kyverno/crm.yaml
sed -i 's|LEGACY_DRIFT_SE087|name: enforce-crm|g' /opt/devsec/kyverno/crm.yaml
cat /opt/devsec/kyverno/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/crm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
