```bash
grep -n 'insecure_default_cfg' /etc/falco/rules.d/cart.yaml
sed -i 's|insecure_default_cfg|Detect cart Shell|g' /etc/falco/rules.d/cart.yaml
cat /etc/falco/rules.d/cart.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/cart.yaml` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
