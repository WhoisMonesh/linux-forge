```bash
grep -n 'LEGACY_DRIFT_SE141' /etc/falco/rules.d/cart.yaml
sed -i 's|LEGACY_DRIFT_SE141|Detect cart Shell|g' /etc/falco/rules.d/cart.yaml
cat /etc/falco/rules.d/cart.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
