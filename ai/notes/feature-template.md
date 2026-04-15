# Feature Template (Optimized for Copilot Agents)

This template is used by the Planner Agent to break down work,  
and by Backend, Frontend, DevOps, Reviewer, and Docs Agents  
to generate consistent, high‑quality output.

Agents MUST follow the structure exactly.

---

## 1. Feature Name

Short, descriptive name.

---

## 2. Summary  

A 2–3 sentence explanation of the feature’s purpose and value.

---

## 3. User Story  

_As a <user>, I want <capability> so that <benefit>._

---

## 4. Functional Requirements  

List all required behaviors.  
Agents must treat each bullet as a mandatory requirement.

---

## 5. Non‑Functional Requirements  

- Performance expectations  
- Security constraints  
- UX constraints  
- Reliability requirements  

---

## 6. API Specification (Backend Agent must implement exactly)

### Endpoints  

List all endpoints with method + path.  
Example:  

- `POST /auth/login`  
- `GET /items/{id}`  

### Request Schema  

JSON structure required by the endpoint.

### Response Schema  

JSON structure returned by the endpoint.

### Error Cases  

List all error conditions with status codes.

---

## 7. UI Specification (Frontend Agent must implement exactly)

### Screens / Components  

List all UI elements involved.

### User Interactions  

Describe how the user interacts with the feature.

### States  

- Loading  
- Success  
- Error  
- Empty  

### API Calls  

List which backend endpoints the UI must call.

---

## 8. Data Model Changes  

List new or modified models, tables, or schemas.

---

## 9. Acceptance Criteria  

Clear, testable conditions.  
Reviewer Agent uses this section to validate the work.

---

## 10. Test Plan  

Backend and Frontend Agents must generate tests for:  

- Unit tests  
- Integration tests  
- Error cases  
- Edge cases  

---

## 11. Architecture Notes  

- Modules affected  
- Data flow  
- Security considerations  
- Performance considerations  

---

## 12. Changelog Entry  

- Added  
- Changed  
- Fixed  
- Notes  

---

## 13. Open Questions  

List unresolved items or decisions needed.
