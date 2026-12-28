```bash
mkdir -p /opt/gitops/gitlab/ember
cat <<'EOF' > /opt/gitops/gitlab/ember/.gitlab-ci.yml
stages: [test, build, deploy]
test_ember:
  stage: test
  script:
    - echo testing ember
EOF
```
