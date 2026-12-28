```bash
grep -n 'LEGACY_DRIFT_T056' /opt/terraform/vars/bucket_versioning.tf
sed -i 's|LEGACY_DRIFT_T056|variable "bucket_versioning"|g' /opt/terraform/vars/bucket_versioning.tf
grep -nE 'resource|module|variable|output' /opt/terraform/vars/bucket_versioning.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/vars/bucket_versioning.tf` contained a drifted/misconfigured value (`LEGACY_DRIFT_T056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
