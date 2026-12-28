```bash
grep -n 'package legacy_se058' /opt/devsec/opa/log.rego
sed -i 's|package legacy_se058|package log.authz|g' /opt/devsec/opa/log.rego
cat /opt/devsec/opa/log.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/log.rego` contained a drifted/misconfigured value (`package legacy_se058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
