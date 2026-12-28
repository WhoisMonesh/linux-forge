```bash
mkdir -p /opt/gitops/gitlab/theta
cat <<'EOF' > /opt/gitops/gitlab/theta/.gitlab-ci.yml
stages: [test, build, deploy]
test_theta:
  stage: test
  script:
    - echo testing theta
EOF
```
