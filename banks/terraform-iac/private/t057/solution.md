```bash
grep -n 'LEGACY_DRIFT_T057' /opt/terraform/vars/alb_idle_timeout.tf
sed -i 's|LEGACY_DRIFT_T057|variable "alb_idle_timeout"|g' /opt/terraform/vars/alb_idle_timeout.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/alb_idle_timeout.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/alb_idle_timeout.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
