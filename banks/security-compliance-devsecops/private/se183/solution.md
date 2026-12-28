```bash
grep -n 'LEGACY_DRIFT_SE183' /etc/falco/rules.d/mail.yaml
sed -i 's|LEGACY_DRIFT_SE183|Detect mail Shell|g' /etc/falco/rules.d/mail.yaml
cat /etc/falco/rules.d/mail.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
