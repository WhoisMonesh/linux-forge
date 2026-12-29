#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/epsilon
cat <<'EOF' > /opt/gitops/gitlab/epsilon/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-epsil | cicd-gitops-advanced/ci005)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing epsilon
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
