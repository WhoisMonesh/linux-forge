```bash
grep -n 'LEGACY_DRIFT_SE082' /opt/devsec/kyverno/chat.yaml
sed -i 's|LEGACY_DRIFT_SE082|name: enforce-chat|g' /opt/devsec/kyverno/chat.yaml
cat /opt/devsec/kyverno/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
