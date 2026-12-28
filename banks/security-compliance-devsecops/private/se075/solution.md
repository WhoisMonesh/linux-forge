```bash
grep -n 'LEGACY_DRIFT_SE075' /opt/devsec/kyverno/boot.yaml
sed -i 's|LEGACY_DRIFT_SE075|name: enforce-boot|g' /opt/devsec/kyverno/boot.yaml
cat /opt/devsec/kyverno/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE075`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
