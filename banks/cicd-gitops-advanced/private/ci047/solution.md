```bash
grep -n 'LEGACY_DRIFT_CI047' /opt/gitops/gitlab/meadow/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI047|test_meadow:|g' /opt/gitops/gitlab/meadow/.gitlab-ci.yml
cat /opt/gitops/gitlab/meadow/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/meadow/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
