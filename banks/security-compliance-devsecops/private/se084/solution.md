```bash
grep -n 'LEGACY_DRIFT_SE084' /opt/devsec/kyverno/cli.yaml
sed -i 's|LEGACY_DRIFT_SE084|name: enforce-cli|g' /opt/devsec/kyverno/cli.yaml
cat /opt/devsec/kyverno/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
