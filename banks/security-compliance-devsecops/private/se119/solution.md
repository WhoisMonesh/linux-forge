```bash
grep -n 'LEGACY_DRIFT_SE119' /opt/devsec/kyverno/kiosk.yaml
sed -i 's|LEGACY_DRIFT_SE119|name: enforce-kiosk|g' /opt/devsec/kyverno/kiosk.yaml
cat /opt/devsec/kyverno/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
