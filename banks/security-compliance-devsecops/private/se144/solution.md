```bash
grep -n 'LEGACY_DRIFT_SE144' /etc/falco/rules.d/chat.yaml
sed -i 's|LEGACY_DRIFT_SE144|Detect chat Shell|g' /etc/falco/rules.d/chat.yaml
cat /etc/falco/rules.d/chat.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/chat.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
