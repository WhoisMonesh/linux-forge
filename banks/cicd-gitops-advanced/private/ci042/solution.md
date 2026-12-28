```bash
mkdir -p /opt/gitops/gitlab/lattice
cat <<'EOF' > /opt/gitops/gitlab/lattice/.gitlab-ci.yml
stages: [test, build, deploy]
test_lattice:
  stage: test
  script:
    - echo testing lattice
EOF
```
