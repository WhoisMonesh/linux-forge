```bash
grep -n 'LEGACY_DRIFT_CI010' /opt/gitops/gitlab/atlas/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI010|test_atlas:|g' /opt/gitops/gitlab/atlas/.gitlab-ci.yml
cat /opt/gitops/gitlab/atlas/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/atlas/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
