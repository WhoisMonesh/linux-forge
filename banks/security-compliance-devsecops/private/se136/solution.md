```bash
grep -n 'LEGACY_DRIFT_SE136' /etc/falco/rules.d/blob.yaml
sed -i 's|LEGACY_DRIFT_SE136|Detect blob Shell|g' /etc/falco/rules.d/blob.yaml
cat /etc/falco/rules.d/blob.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
