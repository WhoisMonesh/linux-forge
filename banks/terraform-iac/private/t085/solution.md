```bash
grep -n 'module "legacy_v1_module"' /opt/terraform/modules/prometheus_amp/main.tf
sed -i 's|module "legacy_v1_module"|module "prometheus_amp"|g' /opt/terraform/modules/prometheus_amp/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/prometheus_amp/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/prometheus_amp/main.tf` contained a drifted/misconfigured value (`module "legacy_v1_module"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
