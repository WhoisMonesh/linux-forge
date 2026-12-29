#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/nimbus
cat <<'EOF' > /opt/gitops/gitlab/nimbus/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-nimbu | cicd-gitops-advanced/ci052)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing nimbus
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
