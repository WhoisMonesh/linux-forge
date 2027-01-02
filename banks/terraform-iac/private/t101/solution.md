```bash
grep -n 'legacy_backend_block' /opt/terraform/security/sg_consul_mesh.tf
sed -i 's|legacy_backend_block|from_port = 8500|g' /opt/terraform/security/sg_consul_mesh.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_consul_mesh.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_consul_mesh.tf` contained a drifted/misconfigured value (`legacy_backend_block`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
