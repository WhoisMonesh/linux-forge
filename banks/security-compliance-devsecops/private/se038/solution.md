```bash
grep -n 'package legacy_se038' /opt/devsec/opa/flag.rego
sed -i 's|package legacy_se038|package flag.authz|g' /opt/devsec/opa/flag.rego
cat /opt/devsec/opa/flag.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/flag.rego` contained a drifted/misconfigured value (`package legacy_se038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
