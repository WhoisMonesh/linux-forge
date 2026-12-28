```bash
grep -n 'LEGACY_DRIFT_CI049' /opt/gitops/gitlab/mesh/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI049|test_mesh:|g' /opt/gitops/gitlab/mesh/.gitlab-ci.yml
cat /opt/gitops/gitlab/mesh/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/mesh/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
