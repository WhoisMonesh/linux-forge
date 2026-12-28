```bash
grep -n 'LEGACY_DRIFT_CI056' /opt/gitops/gitlab/onyx/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI056|test_onyx:|g' /opt/gitops/gitlab/onyx/.gitlab-ci.yml
cat /opt/gitops/gitlab/onyx/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/onyx/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
