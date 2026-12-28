```bash
grep -n 'LEGACY_DRIFT_CI057' /opt/gitops/gitlab/orbit/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI057|test_orbit:|g' /opt/gitops/gitlab/orbit/.gitlab-ci.yml
cat /opt/gitops/gitlab/orbit/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/orbit/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
