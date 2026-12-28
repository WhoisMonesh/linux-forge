```bash
grep -n 'LEGACY_DRIFT_CI029' /opt/gitops/gitlab/frost/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI029|test_frost:|g' /opt/gitops/gitlab/frost/.gitlab-ci.yml
cat /opt/gitops/gitlab/frost/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/frost/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
