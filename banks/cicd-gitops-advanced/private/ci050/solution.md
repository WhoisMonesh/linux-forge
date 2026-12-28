```bash
grep -n 'LEGACY_DRIFT_CI050' /opt/gitops/gitlab/meteor/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI050|test_meteor:|g' /opt/gitops/gitlab/meteor/.gitlab-ci.yml
cat /opt/gitops/gitlab/meteor/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/meteor/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI050`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
