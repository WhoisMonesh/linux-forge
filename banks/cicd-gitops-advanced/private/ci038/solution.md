```bash
grep -n 'LEGACY_DRIFT_CI038' /opt/gitops/gitlab/jet/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI038|test_jet:|g' /opt/gitops/gitlab/jet/.gitlab-ci.yml
cat /opt/gitops/gitlab/jet/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/jet/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
