```bash
grep -n 'deprecated_tf_block' /opt/terraform/security/sg_consul_mesh.tf
sed -i 's|deprecated_tf_block|from_port = 8500|g' /opt/terraform/security/sg_consul_mesh.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_consul_mesh.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_consul_mesh.tf` contained a drifted/misconfigured value (`deprecated_tf_block`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
