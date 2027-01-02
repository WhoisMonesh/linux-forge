```bash
grep -n 'module "legacy_v1_module"' /opt/terraform/modules/s3_bucket/main.tf
sed -i 's|module "legacy_v1_module"|module "s3_bucket"|g' /opt/terraform/modules/s3_bucket/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/s3_bucket/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/s3_bucket/main.tf` contained a drifted/misconfigured value (`module "legacy_v1_module"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
