```bash
mkdir -p /opt/gitops/gitlab/origin
cat <<'EOF' > /opt/gitops/gitlab/origin/.gitlab-ci.yml
stages: [test, build, deploy]
test_origin:
  stage: test
  script:
    - echo testing origin
EOF
```
