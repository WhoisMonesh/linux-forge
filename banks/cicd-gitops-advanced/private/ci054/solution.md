```bash
grep -n 'LEGACY_DRIFT_CI054' /opt/gitops/gitlab/nova/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI054|test_nova:|g' /opt/gitops/gitlab/nova/.gitlab-ci.yml
cat /opt/gitops/gitlab/nova/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/nova/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
