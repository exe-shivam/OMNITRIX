---
name: database-engineering
description: >-
  Use this skill when designing PostgreSQL schemas, configuring Supabase (Auth, Storage,
  Realtime, Row Level Security), writing Drizzle ORM or Prisma models, creating migrations,
  optimizing SQL queries, or setting up pgvector and Redis caching.
---

# Database & Data Engineering

## Core Stack
- **Primary RDBMS**: PostgreSQL (managed via **Supabase** or self-hosted).
- **ORMs & Query Builders**: **Drizzle ORM** (type-safe SQL-first) or **Prisma**.
- **Vector & Cache**: `pgvector` for embeddings/RAG; **Redis** for ephemeral caching, rate-limiting, and pub/sub; **MongoDB** only when unstructured document workloads justify it.

## Non-Negotiable Database Rules
1. **Row Level Security (RLS)**: Enable `ALTER TABLE ... ENABLE ROW LEVEL SECURITY;` on every user/tenant-facing table in Supabase. Write explicit `SELECT`, `INSERT`, `UPDATE`, and `DELETE` policies scoped to `auth.uid()` or tenant claims.
2. **Versioned Migrations**: Every schema change must be a reviewed, versioned migration file (`database/migrations/`). Include rollback/down strategy and never edit production schemas manually.
3. **Multi-Tenancy**: Enforce `tenant_id` / `org_id` isolation at both query and RLS layers, indexed with composite indexes `(tenant_id, created_at)`.
4. **Query Optimization**: Use `EXPLAIN (ANALYZE, BUFFERS)` on non-trivial queries, eliminate N+1 queries, and paginate with keyset/cursor pagination on large tables.
5. **Backups & Recovery**: Verify automated daily backups and test restore procedures before production launch.

## Verification Checklist
- Migration applies cleanly on a fresh database.
- RLS tests verify User A cannot read/write User B's or another tenant's rows.
