```bash
grep -n 'LEGACY_DRIFT_SE080' /opt/devsec/kyverno/cdn.yaml
sed -i 's|LEGACY_DRIFT_SE080|name: enforce-cdn|g' /opt/devsec/kyverno/cdn.yaml
cat /opt/devsec/kyverno/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
