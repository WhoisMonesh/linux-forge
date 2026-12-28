```bash
grep -n 'LEGACY_DRIFT_SE142' /etc/falco/rules.d/cdn.yaml
sed -i 's|LEGACY_DRIFT_SE142|Detect cdn Shell|g' /etc/falco/rules.d/cdn.yaml
cat /etc/falco/rules.d/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cdn.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
