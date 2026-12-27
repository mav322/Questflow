# QuestFlow Backend

Flask REST API powering the QuestFlow SDLC repository checker. It handles file/ZIP uploads, runs deterministic rule checks against five SDLC models, classifies files with Scikit-Learn (`TF-IDF` + `MultinomialNB`), checks basic file structure/AST metrics, and logs audit runs to SQLite.

Built by **Team WayPoint** — Department of Computer Applications, Manipal University Jaipur.

## Core Modules

- `app.py` — Flask app entry point, CORS setup, blueprint registration
- `models/schema.sql` & `models/init_db.py` — SQLite schema and seeding for Waterfall, Agile/Scrum, V-Model, Spiral, and Iterative
- `routes/check_routes.py` — rule checking, content scanning, and ZIP/folder upload endpoints
- `routes/templates_routes.py` — SDLC model metadata and starter scaffold downloads
- `services/rule_engine.py` — rule matching and 0–100% score calculation
- `services/ml_engine.py` — TF-IDF + Multinomial Naive Bayes classifier and artifact quality checks

## API Endpoints

| Endpoint | Method | Description |
| :--- | :--- | :--- |
| `/api/health` | `GET` | Health check |
| `/api/templates` | `GET` | Available SDLC models, tech stacks, and phase rules |
| `/api/scaffold-download` | `GET` | Downloads a starter project `.zip` (`?model=Waterfall`) |
| `/api/check-sdlc` | `POST` | Compliance check from an `existing_files` list |
| `/api/scan-repo` | `POST` | Content-based scan from a `files` mapping |
| `/api/upload-repo` | `POST` | Multipart `.zip` or folder upload and scan |
| `/api/ml-status` | `GET` | Saved classifier metrics and recent audits |
| `/api/audit-history` | `GET` | Stored audit runs from SQLite |
| `/api/audit-details/<id>` | `GET` | Per-file predictions for a specific audit run |

## Quick Start

```bash
pip install -r questflow-backend/requirements.txt
python questflow-backend/models/init_db.py
cd questflow-backend && python app.py
```

In a second terminal:
```bash
cd questflow-frontend && node server.js
```

Open `http://localhost:3000`.