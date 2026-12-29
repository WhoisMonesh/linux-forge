```bash
grep -n 'module "deprecated_mod"' /opt/terraform/modules/prometheus_amp/main.tf
sed -i 's|module "deprecated_mod"|module "prometheus_amp"|g' /opt/terraform/modules/prometheus_amp/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/prometheus_amp/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/prometheus_amp/main.tf` contained a drifted/misconfigured value (`module "deprecated_mod"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
