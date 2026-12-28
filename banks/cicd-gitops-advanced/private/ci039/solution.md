```bash
grep -n 'LEGACY_DRIFT_CI039' /opt/gitops/gitlab/kernel/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI039|test_kernel:|g' /opt/gitops/gitlab/kernel/.gitlab-ci.yml
cat /opt/gitops/gitlab/kernel/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/kernel/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
