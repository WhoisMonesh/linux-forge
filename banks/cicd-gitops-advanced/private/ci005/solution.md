```bash
grep -n 'LEGACY_DRIFT_CI005' /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI005|test_epsilon:|g' /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
cat /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/epsilon/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
