```bash
grep -n 'module "legacy_v1_module"' /opt/terraform/modules/cloudwatch/main.tf
sed -i 's|module "legacy_v1_module"|module "cloudwatch"|g' /opt/terraform/modules/cloudwatch/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/cloudwatch/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/cloudwatch/main.tf` contained a drifted/misconfigured value (`module "legacy_v1_module"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
