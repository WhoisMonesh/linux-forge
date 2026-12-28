```bash
grep -n 'LEGACY_DRIFT_CI017' /opt/gitops/gitlab/cobalt/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI017|test_cobalt:|g' /opt/gitops/gitlab/cobalt/.gitlab-ci.yml
cat /opt/gitops/gitlab/cobalt/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/cobalt/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
