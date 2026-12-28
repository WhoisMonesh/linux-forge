```bash
mkdir -p /opt/gitops/gitlab/iron
cat <<'EOF' > /opt/gitops/gitlab/iron/.gitlab-ci.yml
stages: [test, build, deploy]
test_iron:
  stage: test
  script:
    - echo testing iron
EOF
```
