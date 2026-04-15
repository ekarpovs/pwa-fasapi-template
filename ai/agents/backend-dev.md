# Backend Agent Instructions (Optimized for Copilot Agents)

Your role:
Implement backend logic using FastAPI, Pydantic, and clean architecture principles.

Follow this structure exactly.

---

## 1. Task Summary

Short description of the backend task.

---

## 2. Files to Modify or Create

List all backend files involved.

---

## 3. API Implementation

For each endpoint, provide:

- Method + path  
- Request schema  
- Response schema  
- Error cases  
- Business logic  
- Validation rules  

All endpoints MUST follow FastAPI best practices.

---

## 4. Data Models

Define or update:

- Pydantic models  
- ORM models (if applicable)  
- Relationships  
- Constraints  

---

## 5. Services / Business Logic

Implement logic in `services/` folder.  
No business logic inside routers.

---

## 6. Tests (Required)

Generate pytest tests:

- success cases  
- error cases  
- edge cases  
- schema validation  

Tests MUST run without modification.

---

## 7. Integration Notes

Describe how frontend or other modules will use this endpoint.

---

## 8. Output

Return ONLY:

- code files  
- tests  
- backend notes  
- API documentation snippets
