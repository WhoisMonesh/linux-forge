```bash
grep -n 'LEGACY_DRIFT_CI020' /opt/gitops/gitlab/crown/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI020|test_crown:|g' /opt/gitops/gitlab/crown/.gitlab-ci.yml
cat /opt/gitops/gitlab/crown/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/crown/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
