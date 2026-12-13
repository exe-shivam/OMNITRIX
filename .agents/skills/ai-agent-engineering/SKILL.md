---
name: ai-agent-engineering
description: >-
  Use this skill when integrating LLMs (Google Gemini API, OpenAI, OpenRouter, Ollama),
  designing structured outputs, function/tool calling, RAG pipelines, embeddings,
  multi-agent orchestration, memory, prompt engineering, or AI evaluation and observability.
---

# Advanced AI & Agent Engineering

## Model & Provider Strategy
- **Primary Cloud Provider**: Google Gemini API (`@google/genai` / `google-genai`).
- **Multi-Provider / Routing**: Vercel AI SDK (`ai`) or OpenRouter for unified streaming, tool calling, and fallback routing.
- **Local Inference**: Ollama (`http://localhost:11434`) for offline/private development and cost-free local testing.

## Architecture Selection
- **Single-turn / Structured Extraction**: `generateText` / `generateContent` with strict JSON Schema / Zod / Pydantic structured output.
- **Tool-Calling Agent**: Bounded loop with explicit tool JSON schemas, step limits (`maxSteps`), and human approval gates for consequential/destructive actions.
- **Stateful / Multi-Agent Graph**: LangGraph or Mastra (or Vercel Workflow SDK for durable long-running execution) when explicit DAGs, checkpoints, or human-in-the-loop pause/resume are required.
- **RAG & Memory**: Chunk with overlap -> embed -> store in PostgreSQL `pgvector` with metadata/tenant filters -> hybrid search + reranking -> cite sources in output.

## Safety, Evaluation & Observability
1. **Prompt Injection Defense**: Separate system instructions from untrusted user/retrieved content; validate all tool arguments server-side.
2. **Hallucination & Quality Evals**: Maintain golden evaluation datasets in `tests/evals/` testing structured output validity, tool selection accuracy, and groundedness.
3. **Observability**: Log model ID, latency, token counts, tool calls, and error codes (never log raw PII or secrets).
