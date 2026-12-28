```bash
mkdir -p /opt/gitops/gitlab/apex
cat <<'EOF' > /opt/gitops/gitlab/apex/.gitlab-ci.yml
stages: [test, build, deploy]
test_apex:
  stage: test
  script:
    - echo testing apex
EOF
```
