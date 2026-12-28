```bash
grep -n 'LEGACY_DRIFT_T088' /opt/terraform/modules/argocd_addon/main.tf
sed -i 's|LEGACY_DRIFT_T088|module "argocd_addon"|g' /opt/terraform/modules/argocd_addon/main.tf
grep -nE 'resource|module|variable|output' /opt/terraform/modules/argocd_addon/main.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/modules/argocd_addon/main.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
