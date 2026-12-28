```bash
mkdir -p /opt/gitops/gitlab/nova
cat <<'EOF' > /opt/gitops/gitlab/nova/.gitlab-ci.yml
stages: [test, build, deploy]
test_nova:
  stage: test
  script:
    - echo testing nova
EOF
```
