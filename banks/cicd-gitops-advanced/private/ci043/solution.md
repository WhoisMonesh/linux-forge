```bash
grep -n 'LEGACY_DRIFT_CI043' /opt/gitops/gitlab/legacy/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI043|test_legacy:|g' /opt/gitops/gitlab/legacy/.gitlab-ci.yml
cat /opt/gitops/gitlab/legacy/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/legacy/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI043`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
