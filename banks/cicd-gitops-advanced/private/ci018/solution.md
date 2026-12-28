```bash
grep -n 'LEGACY_DRIFT_CI018' /opt/gitops/gitlab/comet/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI018|test_comet:|g' /opt/gitops/gitlab/comet/.gitlab-ci.yml
cat /opt/gitops/gitlab/comet/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/comet/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
