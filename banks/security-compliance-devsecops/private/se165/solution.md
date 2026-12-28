```bash
grep -n 'LEGACY_DRIFT_SE165' /etc/falco/rules.d/fw.yaml
sed -i 's|LEGACY_DRIFT_SE165|Detect fw Shell|g' /etc/falco/rules.d/fw.yaml
cat /etc/falco/rules.d/fw.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
