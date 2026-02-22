# Project Meta

**This folder contains project management files and AI context documentation.**

These files help you navigate the project, understand its current state, and bring AI assistants up to speed.

---

## 📋 Files in This Folder

### Core Project Management

**[`PROJECT_STATUS.md`](PROJECT_STATUS.md)**
- Current project phase and status
- What's complete vs in-progress vs blocked
- Critical open questions
- Phase transition criteria
- Update this regularly as you make progress!

**[`QUICKSTART.md`](QUICKSTART.md)**
- How to get started with this project
- Your immediate next actions
- Decision workflow guidance
- Tips for working with AI assistants

---

### AI & Documentation Support

**[`AI_SYNC.md`](AI_SYNC.md)** ⭐ **MOST IMPORTANT FILE**
- Complete context for AI assistants (Claude, Gemini, etc.)
- Explains what's been done and what hasn't
- Critical rules for AI assistance
- Document summaries and purposes
- **Paste this entire file into new AI chats to bring them up to speed!**

**[`TEMPLATE_GUIDE.md`](TEMPLATE_GUIDE.md)**
- Explains the documentation templates in `/docs`
- How to use inline learning workbooks
- What each template covers
- Recommended workflow for filling them in

---

### Session Notes

**[`SESSION_SUMMARY.md`](SESSION_SUMMARY.md)**
- Summary of most recent work session
- What was accomplished
- What's next
- Updated after each significant session

---

### Utilities

**[`setup_repo_structure.ps1`](setup_repo_structure.ps1)**
- PowerShell script that created initial directory structure
- Kept for reference but not needed for regular use

---

## 🎯 Quick Reference

### Starting a New Work Session
1. Read `PROJECT_STATUS.md` - Where am I?
2. Review `SESSION_SUMMARY.md` - What did I do last time?
3. Open the template you're working on in `/docs`
4. Continue filling it in

### Bringing AI Up to Speed
1. Copy **entire contents** of `AI_SYNC.md`
2. Paste into new Claude/Gemini chat
3. Tell AI what you're working on
4. Ask for help!

### Making a Major Decision
1. Research alternatives
2. Create trade study in `engineering_workbook.xlsx`
3. Write ADR in `/docs/decision_log/`
4. Update `02_System_Architecture.md`
5. Update `PROJECT_STATUS.md`

---

## 📊 File Maintenance

**Update Regularly:**
- `PROJECT_STATUS.md` - After completing major milestones
- `SESSION_SUMMARY.md` - After each work session

**Update As Needed:**
- `AI_SYNC.md` - When project state significantly changes
- `TEMPLATE_GUIDE.md` - When adding new templates
- `QUICKSTART.md` - When process/workflow changes

**Reference Only:**
- `setup_repo_structure.ps1` - Historical, don't modify

---

## 🔗 Related Resources

**Technical Documentation:**
- `/docs/` - All engineering documentation (requirements, architecture, etc.)
- `/docs/decision_log/` - Architecture Decision Records (ADRs)

**Project Overview:**
- `/README.md` - Main project README at repository root

---

**Remember:** This folder exists to help you stay organized and bring AI assistants up to speed quickly. Keep these files current and you'll always know where you are in the project!
