```bash
grep -n 'LEGACY_DRIFT_SE130' /etc/falco/rules.d/arch.yaml
sed -i 's|LEGACY_DRIFT_SE130|Detect arch Shell|g' /etc/falco/rules.d/arch.yaml
cat /etc/falco/rules.d/arch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
