# Task Handoff Protocol  

_Standardized communication rules for multi‑agent collaboration._

This protocol ensures that every task passed between AI agents is complete, unambiguous, and ready for execution.

---

## 1. Handoff Structure

Every handoff must include:

### **1. Task Summary**

A one‑sentence description of the task.

### **2. Context**

- What has already been done
- What the agent receiving the task needs to know
- Relevant files, modules, or endpoints

### **3. Requirements**

- Functional requirements
- Non‑functional requirements
- Edge cases
- Constraints

### **4. Deliverables**

- Code files
- Tests
- Documentation
- Configurations

### **5. Acceptance Criteria**

Clear, testable conditions.

### **6. Notes for the Next Agent**

- Implementation hints
- Pitfalls to avoid
- Integration points

---

## 2. Handoff Rules

### **Rule 1 — No ambiguity**

Every task must be executable without guessing.

### **Rule 2 — No missing context**

If the next agent needs it, include it.

### **Rule 3 — No hidden dependencies**

List all files, modules, and APIs involved.

### **Rule 4 — No partial requirements**

If something is required, it must be written explicitly.

### **Rule 5 — Always include acceptance criteria**

This ensures the Reviewer Agent can validate the work.

---

## 3. Example Handoff (Backend → Frontend)

**Task Summary:** Implement UI for user login.

**Context:** Backend endpoint `/auth/login` is complete.

**Requirements:**  

- Create login form  
- Validate input  
- Call backend API  
- Handle success/error states  

**Deliverables:**  

- `frontend/js/login.js`  
- `frontend/html/login.html`  
- Tests  

**Acceptance Criteria:**  

- User can log in  
- Errors displayed correctly  
- API call works  

**Notes:**  
Use existing `apiClient.js`.
