```bash
grep -n 'LEGACY_DRIFT_SE153' /etc/falco/rules.d/dns.yaml
sed -i 's|LEGACY_DRIFT_SE153|Detect dns Shell|g' /etc/falco/rules.d/dns.yaml
cat /etc/falco/rules.d/dns.yaml
```

**Root cause & fix:** The pre-staged file `/etc/falco/rules.d/dns.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
