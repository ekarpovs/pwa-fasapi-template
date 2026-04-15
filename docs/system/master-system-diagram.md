flowchart LR
    subgraph DevMachine[Developer Machine / VSCode]
        A[Developer]
        B[Copilot Agents<br/>(Planner, Backend, Frontend, Reviewer, DevOps, Docs)]
    end

    subgraph TemplateRepo[Template Repo<br/>pwa-fastapi-template]
        T1[Scripts<br/>(new_feature, generate_docs,<br/>generate_tests, find_bugs,<br/>refactor, format_code, deploy)]
        T2[Backend<br/>FastAPI]
        T3[Frontend<br/>PWA / JS]
        T4[DevOps<br/>Docker, CI/CD]
        T5[AI System<br/>ai/workflows, ai/agents,<br/>ai/notes, ai/handbook]
    end

    subgraph NewProject[New Project<br/>created via create_project.sh]
        P1[Backend Code]
        P2[Frontend Code]
        P3[DevOps Config]
        P4[Docs & Notes]
        P5[Tests]
    end

    subgraph Remote[GitHub / Remote]
        R1[Template Repo<br/>(marked as template)]
        R2[Project Repo(s)]
    end

    A -->|Edits, Decisions| B
    B -->|Uses templates & handbooks| T5

    A -->|Runs| T1
    T1 -->|Scaffold & Automate| T2
    T1 -->|Scaffold & Automate| T3
    T1 -->|Scaffold & Automate| T4
    T1 -->|Generate & Update| T5

    A -->|./create_project.sh| NewProject
    T2 --> P1
    T3 --> P2
    T4 --> P3
    T5 --> P4
    T1 --> P5

    NewProject -->|git push| R2
    TemplateRepo -->|git push| R1
    R1 -->|Use as template| R2

