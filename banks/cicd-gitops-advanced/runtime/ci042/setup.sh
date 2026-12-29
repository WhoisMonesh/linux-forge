#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/lattice
cat <<'EOF' > /opt/gitops/gitlab/lattice/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-latti | cicd-gitops-advanced/ci042)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing lattice
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
