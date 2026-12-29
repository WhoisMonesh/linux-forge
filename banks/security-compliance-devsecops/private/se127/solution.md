```bash
grep -n 'insecure_default_cfg' /etc/falco/rules.d/alert.yaml
sed -i 's|insecure_default_cfg|Detect alert Shell|g' /etc/falco/rules.d/alert.yaml
cat /etc/falco/rules.d/alert.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/alert.yaml` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
