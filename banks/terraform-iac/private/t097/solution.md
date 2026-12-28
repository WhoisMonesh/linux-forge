```bash
grep -n 'LEGACY_DRIFT_T097' /opt/terraform/security/sg_prom_scrape.tf
sed -i 's|LEGACY_DRIFT_T097|from_port = 9090|g' /opt/terraform/security/sg_prom_scrape.tf
grep -nE 'resource|module|variable|output' /opt/terraform/security/sg_prom_scrape.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/security/sg_prom_scrape.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
