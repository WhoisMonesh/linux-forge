```bash
mkdir -p /opt/gitops/gitlab/nimbus
cat <<'EOF' > /opt/gitops/gitlab/nimbus/.gitlab-ci.yml
stages: [test, build, deploy]
test_nimbus:
  stage: test
  script:
    - echo testing nimbus
EOF
```
