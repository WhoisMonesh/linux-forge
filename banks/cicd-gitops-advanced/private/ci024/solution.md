```bash
grep -n 'LEGACY_DRIFT_CI024' /opt/gitops/gitlab/ember/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI024|test_ember:|g' /opt/gitops/gitlab/ember/.gitlab-ci.yml
cat /opt/gitops/gitlab/ember/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/ember/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
