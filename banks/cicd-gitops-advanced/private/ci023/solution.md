```bash
grep -n 'LEGACY_DRIFT_CI023' /opt/gitops/gitlab/edge/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI023|test_edge:|g' /opt/gitops/gitlab/edge/.gitlab-ci.yml
cat /opt/gitops/gitlab/edge/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/edge/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
