```bash
grep -n 'LEGACY_DRIFT_SE172' /etc/falco/rules.d/hook.yaml
sed -i 's|LEGACY_DRIFT_SE172|Detect hook Shell|g' /etc/falco/rules.d/hook.yaml
cat /etc/falco/rules.d/hook.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
