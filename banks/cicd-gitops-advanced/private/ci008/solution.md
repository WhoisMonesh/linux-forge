```bash
grep -n 'LEGACY_DRIFT_CI008' /opt/gitops/gitlab/omega/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI008|test_omega:|g' /opt/gitops/gitlab/omega/.gitlab-ci.yml
cat /opt/gitops/gitlab/omega/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/omega/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
