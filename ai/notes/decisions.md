# Architecture & Development Decisions Log 

A living record of important technical and architectural decisions.

This document captures **why** certain decisions were made, not just **what** was done.  
It helps maintain long‑term clarity, especially when multiple AI agents collaborate.

---

## How to Use This File

Every time a significant decision is made, add an entry using the template below.

Good candidates for entries:

- API design choices  
- Data model changes  
- Security decisions  
- Performance trade‑offs  
- Frontend architecture changes  
- DevOps or CI/CD changes  
- Tooling or dependency decisions  
- Anything that affects future development  

---

## Decision Entry Template

### **Decision ID:**  

A short unique identifier, e.g. `API-001`, `ARCH-004`.

### **Title:**  

Short description of the decision.

### **Date:**  

YYYY‑MM‑DD

### **Context:**  

What problem or situation led to this decision?  
Include constraints, requirements, and relevant background.

### **Options Considered:**  

- Option A — pros/cons  
- Option B — pros/cons  
- Option C — pros/cons  

### **Decision:**  

What was chosen and why.

### **Consequences:**  

- Positive outcomes  
- Negative outcomes  
- Long‑term implications  

### **Related Files / Modules:**  

List affected code areas.

### **Notes for Future Developers:**  

Anything that will matter later.

---

## Example Entry

**Decision ID:** API-001  
**Title:** Authentication method for user login  
**Date:** 2026‑04‑13  
**Context:**  

We needed a secure, lightweight authentication mechanism suitable for a PWA with no backend session storage.

**Options Considered:**

- **JWT (stateless)** — scalable, works well with PWAs, no server storage  
- **Session cookies** — simpler but requires server‑side session store  
- **OAuth2** — powerful but overkill for MVP  

**Decision:**  

Use **JWT access + refresh tokens** with FastAPI’s OAuth2PasswordBearer.

**Consequences:**  

- Works well with PWA offline mode  
- Easy to integrate with frontend  
- Requires token refresh logic  

**Related Files:**  

- `backend/app/routers/auth.py`  
- `frontend/js/auth.js`  

**Notes:**  

Revisit token expiration strategy when scaling to multi‑device login.
