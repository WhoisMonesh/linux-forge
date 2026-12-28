```bash
grep -n 'LEGACY_DRIFT_CI035' /opt/gitops/gitlab/horizon/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI035|test_horizon:|g' /opt/gitops/gitlab/horizon/.gitlab-ci.yml
cat /opt/gitops/gitlab/horizon/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/horizon/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
