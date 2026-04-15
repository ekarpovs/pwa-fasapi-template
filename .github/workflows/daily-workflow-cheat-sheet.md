# Daily Workflow Cheat Sheet (Copilot + Claude inside VSCode)

## 1. Morning setup

- Open workspace: `your-project.code-workspace`
- Open Copilot Chat
- Review `ai/notes/decisions.md` and current feature spec

## 2. Plan today’s work

Agent: Claude Opus  
Load: `ai/prompts/planner.md`  
Ask: “Help me choose 2–3 tasks to do today.”

## 3. Implement tasks

Frontend → Copilot Default → Edit  
Backend → Claude Opus → Ask  
DevOps → Claude Opus → Ask  

## 4. Review

Agent: Copilot  
Load: reviewer.md  
Ask: “Review this diff.”

## 5. Documentation

Agent: Claude Opus  
Load: docs.md  
Ask: “Update README and API docs.”

## 6. Git flow

task/* → feature/* → develop → main

## 7. End-of-day

Update `ai/notes/decisions.md` with any new decisions or changes.
