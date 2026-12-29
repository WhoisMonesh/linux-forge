```bash
grep -n 'deprecated_tf_block' /opt/terraform/security/sg_postgres_priv.tf
sed -i 's|deprecated_tf_block|from_port = 5432|g' /opt/terraform/security/sg_postgres_priv.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_postgres_priv.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_postgres_priv.tf` contained a drifted/misconfigured value (`deprecated_tf_block`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
