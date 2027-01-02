#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/zeta
cat <<'EOF' > /opt/gitops/gitlab/zeta/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-zeta | cicd-gitops-advanced/ci006)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing zeta
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
