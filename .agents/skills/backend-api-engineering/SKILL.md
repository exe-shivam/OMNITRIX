---
name: backend-api-engineering
description: >-
  Use this skill when designing or implementing Node.js/Express or Python/FastAPI
  backend services, REST APIs, WebSockets, webhooks, background jobs, authentication,
  authorization, structured logging, or error handling.
---

# Backend & API Engineering

## Supported Runtimes & Frameworks
- **TypeScript / Node.js**: Express.js (or Next.js Route Handlers for BFF), Zod validation, structured logging (Pino/Winston).
- **Python**: FastAPI + Pydantic v2 + `uv` / `uvicorn`, async I/O (`httpx`, `asyncpg`).

## API Design & Security Standards
1. **Contract-First**: Define request/response schemas (Zod / Pydantic) and OpenAPI docs (`/docs` in FastAPI, OpenAPI spec in Express).
2. **Consistent Error Envelope**:
   Return structured errors `{ "error": { "code": "...", "message": "...", "requestId": "..." } }` with proper HTTP status codes (`400`, `401`, `403`, `404`, `409`, `422`, `429`, `500`). Never leak stack traces or internal SQL errors in production.
3. **AuthN & AuthZ**: Verify JWT/session on every protected route; enforce RBAC/resource ownership server-side—never trust client-supplied user IDs or roles.
4. **Webhooks & Realtime**: Verify webhook HMAC signatures, enforce idempotency keys, and authenticate WebSocket handshakes.
5. **Resilience**: Set explicit timeouts on all outbound HTTP/DB calls, implement bounded retries with jitter, and handle `SIGTERM`/`SIGINT` for graceful shutdown.

## Verification Checklist
- Unit + integration tests for happy paths, validation failures (`400`/`422`), unauthorized (`401`/`403`), and idempotency.
- Dependency audit (`npm audit` / `pip-audit`) clean of critical/high vulnerabilities.
