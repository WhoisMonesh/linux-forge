```bash
mkdir -p /opt/gitops/gitlab/edge
cat <<'EOF' > /opt/gitops/gitlab/edge/.gitlab-ci.yml
stages: [test, build, deploy]
test_edge:
  stage: test
  script:
    - echo testing edge
EOF
```
