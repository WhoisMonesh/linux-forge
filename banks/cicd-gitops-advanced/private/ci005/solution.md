```bash
grep -n 'deprecated_ci_target' /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
sed -i 's|deprecated_ci_target|test_epsilon:|g' /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
cat /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/epsilon/.gitlab-ci.yml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
