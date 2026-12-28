```bash
grep -n 'LEGACY_DRIFT_CI026' /opt/gitops/gitlab/fiber/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI026|test_fiber:|g' /opt/gitops/gitlab/fiber/.gitlab-ci.yml
cat /opt/gitops/gitlab/fiber/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/fiber/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
