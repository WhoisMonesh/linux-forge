```bash
grep -n 'LEGACY_DRIFT_CI059' /opt/gitops/gitlab/oxide/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI059|test_oxide:|g' /opt/gitops/gitlab/oxide/.gitlab-ci.yml
cat /opt/gitops/gitlab/oxide/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/oxide/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
