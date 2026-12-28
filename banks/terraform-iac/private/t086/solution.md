```bash
grep -n 'LEGACY_DRIFT_T086' /opt/terraform/modules/grafana_amg/main.tf
sed -i 's|LEGACY_DRIFT_T086|module "grafana_amg"|g' /opt/terraform/modules/grafana_amg/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/grafana_amg/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/grafana_amg/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
