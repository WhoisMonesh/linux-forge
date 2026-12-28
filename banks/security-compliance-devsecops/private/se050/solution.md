```bash
grep -n 'package legacy_se050' /opt/devsec/opa/iam.rego
sed -i 's|package legacy_se050|package iam.authz|g' /opt/devsec/opa/iam.rego
cat /opt/devsec/opa/iam.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/iam.rego` contained a drifted/misconfigured value (`package legacy_se050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
