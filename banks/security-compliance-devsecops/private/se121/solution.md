```bash
grep -n 'LEGACY_DRIFT_SE121' /opt/devsec/kyverno/mail.yaml
sed -i 's|LEGACY_DRIFT_SE121|name: enforce-mail|g' /opt/devsec/kyverno/mail.yaml
cat /opt/devsec/kyverno/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
