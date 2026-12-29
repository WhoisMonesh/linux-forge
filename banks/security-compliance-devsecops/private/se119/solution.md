```bash
grep -n 'insecure_default_cfg' /opt/devsec/kyverno/kiosk.yaml
sed -i 's|insecure_default_cfg|name: enforce-kiosk|g' /opt/devsec/kyverno/kiosk.yaml
cat /opt/devsec/kyverno/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/kiosk.yaml` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
