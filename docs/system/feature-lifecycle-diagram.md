flowchart TD
    FR[Feature Request<br/>feature-request-template.md]
    PL[Planner Agent<br/>plan & tasks]
    BE[Backend Agent<br/>FastAPI + tests]
    FE[Frontend Agent<br/>UI + tests]
    DO[DevOps Agent<br/>Docker + CI/CD]
    RV[Reviewer Agent<br/>review & approval]
    DC[Docs Agent<br/>docs + changelog]
    MR[Merge to develop<br/>and/or main]
    DP[deploy.sh<br/>Deploy to prod]

    FR --> PL
    PL --> BE
    PL --> FE
    PL --> DO

    BE --> RV
    FE --> RV
    DO --> RV

    RV -->|Changes required| BE
    RV -->|Changes required| FE
    RV -->|Changes required| DO

    RV -->|Approved| DC
    DC --> MR
    MR --> DP

