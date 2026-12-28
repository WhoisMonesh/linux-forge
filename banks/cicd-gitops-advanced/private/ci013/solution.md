```bash
grep -n 'LEGACY_DRIFT_CI013' /opt/gitops/gitlab/carbon/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI013|test_carbon:|g' /opt/gitops/gitlab/carbon/.gitlab-ci.yml
cat /opt/gitops/gitlab/carbon/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/carbon/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
