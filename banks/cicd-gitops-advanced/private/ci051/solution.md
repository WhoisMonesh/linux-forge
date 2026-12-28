```bash
mkdir -p /opt/gitops/gitlab/nexus
cat <<'EOF' > /opt/gitops/gitlab/nexus/.gitlab-ci.yml
stages: [test, build, deploy]
test_nexus:
  stage: test
  script:
    - echo testing nexus
EOF
```
