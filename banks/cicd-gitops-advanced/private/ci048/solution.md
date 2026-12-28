```bash
grep -n 'LEGACY_DRIFT_CI048' /opt/gitops/gitlab/mercury/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI048|test_mercury:|g' /opt/gitops/gitlab/mercury/.gitlab-ci.yml
cat /opt/gitops/gitlab/mercury/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/mercury/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
