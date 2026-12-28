```bash
mkdir -p /opt/gitops/gitlab/frost
cat <<'EOF' > /opt/gitops/gitlab/frost/.gitlab-ci.yml
stages: [test, build, deploy]
test_frost:
  stage: test
  script:
    - echo testing frost
EOF
```
