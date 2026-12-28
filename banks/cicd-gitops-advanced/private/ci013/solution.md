```bash
mkdir -p /opt/gitops/gitlab/carbon
cat <<'EOF' > /opt/gitops/gitlab/carbon/.gitlab-ci.yml
stages: [test, build, deploy]
test_carbon:
  stage: test
  script:
    - echo testing carbon
EOF
```
