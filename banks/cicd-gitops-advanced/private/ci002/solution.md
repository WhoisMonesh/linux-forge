```bash
grep -n 'LEGACY_DRIFT_CI002' /opt/gitops/gitlab/beta/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI002|test_beta:|g' /opt/gitops/gitlab/beta/.gitlab-ci.yml
cat /opt/gitops/gitlab/beta/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/beta/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
