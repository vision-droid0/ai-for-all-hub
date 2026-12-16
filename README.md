# AI For All Hub

A community-driven **AI Learning Resources & Prompt Library** built with **Serverpod** (Dart + PostgreSQL) and **Flutter** for the **AI For @all** hackathon.

## Features
- **AI Resources Hub**: Browse, filter by category (`Models`, `Learning`, `Tools`, `Datasets`), upvote, and contribute AI tools and learning links backed by PostgreSQL.
- **Prompt Library**: Browse reusable AI prompt templates, copy prompts with one tap, and submit new templates.
- **Serverpod Cloud Ready**: Configured with Serverpod 4.2.0 endpoints, database migrations, and Flutter web hosting.

## Project Structure
- `ai_for_all_server`: Serverpod backend (`AiResource` & `PromptTemplate` models, `ResourceEndpoint` & `PromptEndpoint`, PostgreSQL migrations).
- `ai_for_all_client`: Auto-generated type-safe Dart client.
- `ai_for_all_flutter`: Material 3 Flutter client app.

## Running Locally
```bash
cd ai_for_all_server
docker compose up --build --detach
dart bin/main.dart --apply-migrations
```
In another terminal:
```bash
cd ai_for_all_flutter
flutter run
```
