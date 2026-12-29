```bash
grep -n 'package default_policy' /opt/devsec/opa/job.rego
sed -i 's|package default_policy|package job.authz|g' /opt/devsec/opa/job.rego
cat /opt/devsec/opa/job.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/job.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
