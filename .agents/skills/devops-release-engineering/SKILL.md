---
name: devops-release-engineering
description: >-
  Use this skill when configuring Git workflows, Dockerfiles, GitHub Actions CI/CD,
  environment management, cloud deployments, Sentry error tracking, logging, backups,
  or release preparation.
---

# DevOps & Release Engineering

## Deployment Architecture Alignment
- Match hosting to the actual workload:
  - **Next.js / Frontend / Edge**: Vercel (or containerized Node).
  - **Long-running Backend / WebSockets / Workers / FastAPI**: Containerized Docker services (Cloud Run, Fly.io, Railway, ECS, or Vercel Services/Daemons)—never force stateful/long-running workers into short-lived serverless functions.

## CI/CD & Release Standards
1. **GitHub Actions Gates**: Every PR to `develop` or `main` must run lint, typecheck, unit/integration tests, security audit, and production build.
2. **Docker Best Practices**: Multi-stage builds, non-root user, pinned base image digests/versions, `.dockerignore`, healthcheck endpoint (`/healthz`).
3. **Observability**: Configure Sentry for error tracking + release sourcemaps, structured JSON logs with `requestId`, and uptime alerts.
4. **Environment & Backups**: Separate `dev`, `staging`, and `prod` credentials; verify automated DB backups and rollback steps before releasing.
