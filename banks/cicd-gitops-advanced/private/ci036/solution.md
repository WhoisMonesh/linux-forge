```bash
grep -n 'LEGACY_DRIFT_CI036' /opt/gitops/gitlab/iron/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI036|test_iron:|g' /opt/gitops/gitlab/iron/.gitlab-ci.yml
cat /opt/gitops/gitlab/iron/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/iron/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
