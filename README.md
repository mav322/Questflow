# QuestFlow

A web application that checks project repositories against standard SDLC models (Waterfall, Agile/Scrum, V-Model, Spiral, and Iterative). It inspects folder structure, classifies project files with a Scikit-Learn TF-IDF + Multinomial Naive Bayes model, parses basic Python/JS code structure, and stores audit history in SQLite.

Built as an academic project by **Team WayPoint** (Department of Computer Applications, Manipal University Jaipur).

[![CI](https://github.com/mav322/Questflow/actions/workflows/ci.yml/badge.svg)](https://github.com/mav322/Questflow/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Release](https://img.shields.io/badge/Release-v1.0.0-brightgreen.svg)](https://github.com/mav322/Questflow/tree/v1.0.0)

## What It Does

- **Folder & ZIP scanning:** Uploads or accepts repository directories and evaluates nested subfolders against SDLC rules.
- **Artifact classification:** Uses TF-IDF vectorization and Multinomial Naive Bayes (Scikit-Learn) to categorize files into lifecycle phases (*Requirements, Design, Source, Testing, DevOps, Documentation*).
- **Basic code checks:** Inspects Python and JavaScript ASTs for line counts, functions, classes, tests, and empty stub functions.
- **Prerequisite step tracking:** Unlocks checklist milestones in dependency order per selected SDLC model.
- **Five built-in models:** Waterfall, Agile/Scrum, V-Model, Spiral, and Iterative.

## Architecture

```text
Browser UI (http://localhost:3000)
        |
        v
Node.js static server & /api/* proxy (port 3000)
        |
        v
Python Flask API (port 5000)
  - Rule engine (0-100% compliance score)
  - File classifier (TF-IDF + MultinomialNB)
  - AST syntax checks
  - SQLite storage (questflow.db)
```

> Note: `docker-compose.yml` currently packages both the Node.js server and Flask API in a single container with a named volume (`questflow-db-data`), bridge network, and `/api/health` healthcheck.

## Running Locally

### Prerequisites
- Python 3.12+
- Node.js 18+ / npm 9+

### Quick Start (Windows)
Run `start.bat` from the repository root. It starts the Flask API on port `5000`, starts the Node.js server on port `3000`, and opens `http://localhost:3000`.

### Manual Setup

**Backend (Flask):**
```bash
cd questflow-backend
pip install -r requirements.txt
python models/init_db.py   # initializes schema and seeds the 5 SDLC models
python app.py
```

**Frontend (Node.js):**
```bash
cd questflow-frontend
node server.js
```

Open `http://localhost:3000`.

### Docker
```bash
docker compose up --build
```

## Tests & CI

Run the unit test suite after initializing the database:
```bash
python questflow-backend/models/init_db.py
python -m unittest discover -s tests -p "test_*.py"
```

The GitHub Actions workflow (`.github/workflows/ci.yml`) checks JavaScript syntax, seeds SQLite, runs the Python `unittest` suite, and verifies the repository's own Waterfall compliance score (`>= 90%`).

## Project Files

- `docs/` — SRS, user stories, architecture diagram, test matrix
- `questflow-backend/` — Flask API, SQLite schema/seeder, rule engine, classifier
- `questflow-frontend/` — vanilla JS UI and Node.js proxy (`server.js`)
- `tests/` — Python `unittest` suites
- `Dockerfile`, `docker-compose.yml`, `.github/workflows/ci.yml` — container build and CI

*(Note: `1_Requirements/`, `2_Design/`, `4_Testing/`, and `5_DevOps/` mirror the numbered phase layout expected by the Waterfall compliance check in CI.)*

## License

MIT — see [LICENSE](LICENSE).