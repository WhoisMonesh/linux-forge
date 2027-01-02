#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/flare
cat <<'EOF' > /opt/gitops/gitlab/flare/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-flare | cicd-gitops-advanced/ci027)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing flare
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
