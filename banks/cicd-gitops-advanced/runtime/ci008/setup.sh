#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/omega
cat <<'EOF' > /opt/gitops/gitlab/omega/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-omega | cicd-gitops-advanced/ci008)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing omega
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
