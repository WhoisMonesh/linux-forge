```bash
grep -n 'deprecated_tf_block' /opt/terraform/security/sg_prom_scrape.tf
sed -i 's|deprecated_tf_block|from_port = 9090|g' /opt/terraform/security/sg_prom_scrape.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_prom_scrape.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_prom_scrape.tf` contained a drifted/misconfigured value (`deprecated_tf_block`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
