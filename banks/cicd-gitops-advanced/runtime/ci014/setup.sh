#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/cedar
cat <<'EOF' > /opt/gitops/gitlab/cedar/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-cedar | cicd-gitops-advanced/ci014)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing cedar
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
