# AI Team Inside VSCode

## Diagram

┌──────────────────────────────────────────────────────────────┐
│                        VSCode Environment                     │
│                                                              │
│  ┌──────────────────────────┐   ┌──────────────────────────┐ │
│  │      Copilot Chat        │   │      Code Editor         │ │
│  │  (Agent / Ask / Edit)    │   │  (Inline Copilot magic)  │ │
│  └─────────────┬────────────┘   └──────────────┬───────────┘ │
│                │                                 │             │
│                ▼                                 ▼             │
│     ┌───────────────────┐              ┌───────────────────┐   │
│     │  Claude Opus      │              │   Copilot Default │   │
│     │ (Reasoning Agent) │              │ (Inline Developer)│   │
│     └───────┬───────────┘              └──────────┬────────┘   │
│             │                                        │           │
│             ▼                                        ▼           │
│   ┌──────────────────────┐                ┌────────────────────┐ │
│   │ Planner / Architect  │                │ Frontend Developer │ │
│   │ Backend Developer    │                │ Reviewer / Debugger│ │
│   │ DevOps Engineer      │                │ Small Fixes Agent  │ │
│   │ Documentation Writer │                └────────────────────┘ │
│   └──────────────────────┘                                        │
│                                                              │
└──────────────────────────────────────────────────────────────┘
