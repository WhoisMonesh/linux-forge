```bash
grep -n 'LEGACY_DRIFT_CI012' /opt/gitops/gitlab/bridge/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI012|test_bridge:|g' /opt/gitops/gitlab/bridge/.gitlab-ci.yml
cat /opt/gitops/gitlab/bridge/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/bridge/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
