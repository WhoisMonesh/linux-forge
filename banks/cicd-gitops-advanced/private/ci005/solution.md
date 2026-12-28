```bash
mkdir -p /opt/gitops/gitlab/epsilon
cat <<'EOF' > /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
stages: [test, build, deploy]
test_epsilon:
  stage: test
  script:
    - echo testing epsilon
EOF
```
