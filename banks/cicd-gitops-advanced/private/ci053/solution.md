```bash
mkdir -p /opt/gitops/gitlab/node
cat <<'EOF' > /opt/gitops/gitlab/node/.gitlab-ci.yml
stages: [test, build, deploy]
test_node:
  stage: test
  script:
    - echo testing node
EOF
```
