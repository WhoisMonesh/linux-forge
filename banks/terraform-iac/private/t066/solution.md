```bash
grep -n 'module "deprecated_mod"' /opt/terraform/modules/s3_bucket/main.tf
sed -i 's|module "deprecated_mod"|module "s3_bucket"|g' /opt/terraform/modules/s3_bucket/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/s3_bucket/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/s3_bucket/main.tf` contained a drifted/misconfigured value (`module "deprecated_mod"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
