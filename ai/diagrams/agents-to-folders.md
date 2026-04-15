# How VSCode Agents Map to the Folder Structure

## Diagram

                                      ┌──────────────────────────────┐
                                      │          VSCode              │
                                      │     Copilot Chat Panel       │
                                      │   (Agent / Ask / Edit)       │
                                      └───────────────┬──────────────┘
                                                      │
                                                      ▼
                         ┌────────────────────────────────────────────────────┐
                         │            Select Copilot Agent                    │
                         └───────────────────┬────────────────────────────────┘
                                             │
                                             ▼
┌──────────────────────────────────────────────────────────────────────────────────────────────┐
│                                      Project Folder Structure                                 │
└───────────────────────────────────────┬───────────────────────────────────────────────────────┘
                                        ▼

## Full Mapping Table

+---------------------------+-------------------------------+-------------------------------+
| Folder / File Type        | Purpose                       | Recommended Agent             |
+---------------------------+-------------------------------+-------------------------------+
| frontend/                 | PWA UI, JS, HTML, CSS         | Copilot Default               |
| backend/                  | FastAPI backend               | Claude Opus                   |
| docker/                   | Dockerfiles, compose          | Claude Opus                   |
| ai/prompts/               | System prompts                | Claude Opus                   |
| ai/workflows/             | Process docs                  | Claude Opus                   |
| ai/notes/                 | Architecture notes            | Claude Opus                   |
| README.md                 | Documentation                 | Claude Opus                   |
| .vscode/                  | Editor config                 | Copilot Default               |
+---------------------------+-------------------------------+-------------------------------+
