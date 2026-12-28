```bash
grep -n 'LEGACY_DRIFT_CI060' /opt/gitops/gitlab/peak/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI060|test_peak:|g' /opt/gitops/gitlab/peak/.gitlab-ci.yml
cat /opt/gitops/gitlab/peak/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/peak/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
