```bash
mkdir -p /opt/gitops/gitlab/bridge
cat <<'EOF' > /opt/gitops/gitlab/bridge/.gitlab-ci.yml
stages: [test, build, deploy]
test_bridge:
  stage: test
  script:
    - echo testing bridge
EOF
```
