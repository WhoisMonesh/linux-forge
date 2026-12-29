```bash
grep -n 'module "deprecated_mod"' /opt/terraform/modules/cloudwatch/main.tf
sed -i 's|module "deprecated_mod"|module "cloudwatch"|g' /opt/terraform/modules/cloudwatch/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/cloudwatch/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/cloudwatch/main.tf` contained a drifted/misconfigured value (`module "deprecated_mod"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
