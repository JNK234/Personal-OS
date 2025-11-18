# Blogging Agent MCP Integration Project

**Project Status:** In Progress - Active Builder Work
**Priority:** URGENT - Blocking Daily Learning Workflow
**Deadline:** Ship Phase 1 by Oct 27 (Sunday)
**Repo Location:** `/Users/jnk789/Developer/Agentic Blogging Assistant/Agentic-Blogging-Assistant/`
**Planning Workspace:** `/Users/jnk789/Desktop/Personal-OS/` (this file)

---

## ⚠️ **URGENCY CONTEXT**

**Why This Must Ship ASAP:**
This system is the gateway to your daily learning/publishing workflow. Once MCP + publishing is live, you can:
1. Learn deeply (AI topics, papers, implementations)
2. Command: "Hey Claude, write a blog about what I learned"
3. Auto-publish to all platforms
4. Result: 20-30 technical blogs by December = portfolio gold for Anthropic

**Current Blocker:** Can't start daily learning loop until this ships.

**Timeline:**
- **Wed Oct 22:** Builder sessions today (5 hours on MCP)
- **Fri Oct 24 morning:** Continue (2.5 hours)
- **Weekend Oct 26-27:** SHIP Phase 1 (4+ hours)
- **By Oct 27:** System fully operational

---

## 🎯 Project Goal

Transform the existing blogging agent into an MCP server that integrates with Claude Code, enabling:
1. Voice-activated blog generation ("Write a blog about X")
2. Automated publishing to multiple platforms (Substack, X, LinkedIn, Portfolio)
3. End-to-end content creation → distribution pipeline

**Why This Matters for Anthropic:**
- Demonstrates full-stack AI engineering (LangGraph, MCP, API integrations)
- Shows production-ready agentic system design
- Proves ability to build tools that compound productivity
- Live portfolio piece that's actively used

---

## ✅ What's Already Built

### Existing System (5+ months of work)
**Location:** `/Users/jnk789/Developer/Agentic Blogging Assistant/`

**Tech Stack:**
- FastAPI backend (port 8000)
- Streamlit frontend
- 5 LangGraph agents (content parsing, outline generation, drafting, refinement, social media)
- ChromaDB vector store with HyDE RAG
- Multi-LLM support (OpenAI, Claude, Gemini, Deepseek, OpenRouter)

**Current Capabilities:**
✅ Parse .ipynb, .md, .py files
✅ Generate blog outlines with difficulty assessment
✅ Draft high-quality blog posts (section-by-section with quality loops)
✅ Refine content with feedback incorporation
✅ Generate X/LinkedIn promotional content (text only - not posted)

**What Works:**
- Content generation pipeline (topic → outline → draft → refinement)
- Quality validation and iterative improvement
- Multi-provider LLM abstraction
- Vector-based semantic search

---

## ❌ What's Missing (The "Last Mile")

### 1. Publishing Integrations
- [ ] **Substack API** - Auto-publish blogs to Substack
- [ ] **X (Twitter) API** - Post content to X
- [ ] **LinkedIn API** - Post content to LinkedIn
- [ ] **Portfolio Site** - Deploy to personal website

### 2. MCP Server Interface
- [ ] MCP protocol implementation
- [ ] Tool definitions for Claude Code
- [ ] State management for async operations
- [ ] Configuration integration

### 3. Orchestration Layer
- [ ] End-to-end workflow (generate → publish everywhere)
- [ ] Scheduling system (auto-publish cadence)
- [ ] Status tracking and notifications

---

## 🏗️ Implementation Plan

### Phase 1: MCP Server Foundation (Tonight, 9:30-11 PM)
**Goal:** Get basic MCP server running that Claude Code can call

**Tasks:**
1. Review MCP protocol documentation
2. Create MCP server wrapper around existing FastAPI backend
3. Define initial tool schemas:
   - `generate_blog_from_file(filepath, topic)`
   - `generate_blog_from_topic(topic, guidelines)`
   - `get_blog_status(job_id)`
   - `list_projects()`
4. Test basic integration with Claude Code
5. Document configuration steps

**Deliverable:** Claude Code can trigger blog generation

---

### Phase 2: Publishing Infrastructure (Tomorrow - Dedicated Builder Session)
**Goal:** Ship at least ONE publishing integration end-to-end

**Priority Order (pick ONE to ship first):**
1. **Substack** (easiest - has API, good for reach)
2. **X/LinkedIn** (high visibility, professional network)
3. **Portfolio** (depends on site architecture)

**Tasks for Substack Integration:**
- [ ] Research Substack API documentation
- [ ] Set up API credentials
- [ ] Implement `publish_to_substack(blog_content, title, subtitle)`
- [ ] Test end-to-end: generate → publish
- [ ] Add error handling and retry logic

**Deliverable:** One-command blog publishing to Substack

---

### Phase 3: Multi-Platform Publishing (Week of Oct 21-27)
**Goal:** Complete all publishing integrations

**X (Twitter) Integration:**
- [ ] Set up X Developer account
- [ ] Get API credentials
- [ ] Implement thread posting (blog summary → thread)
- [ ] Add `post_to_x(content, thread_mode=True)`

**LinkedIn Integration:**
- [ ] Set up LinkedIn Developer account
- [ ] Get API credentials
- [ ] Implement post API
- [ ] Add `post_to_linkedin(content, article_url)`

**Portfolio Integration:**
- [ ] Identify portfolio architecture (Next.js? GitHub Pages?)
- [ ] Implement deployment automation
- [ ] Add `publish_to_portfolio(blog_content, metadata)`

**Orchestration:**
- [ ] Implement `publish_everywhere(blog_id, platforms=['substack', 'x', 'linkedin'])`
- [ ] Add scheduling system
- [ ] Add status dashboard

**Deliverable:** Full multi-platform publishing from one command

---

### Phase 4: Automation & Polish (Week of Oct 28+)
**Goal:** Make it compound productivity automatically

**Features:**
- [ ] Weekly publishing schedule automation
- [ ] Content calendar integration
- [ ] Analytics tracking (views, engagement)
- [ ] Notification system (Discord/Slack when published)
- [ ] Template library for different blog types

---

## 📋 Open Questions (Answer Before Tonight)

### Platform Setup
1. **Substack:** Do you have account? Need API setup?
2. **X:** Developer account ready? API tier?
3. **LinkedIn:** Developer account? Permissions?
4. **Portfolio:** What's the tech stack? Where's it hosted?

### Integration Priority
**Which platform should we ship FIRST?**
- Substack? (easiest)
- X? (most reach)
- LinkedIn? (professional)
- Portfolio? (owned platform)

### Configuration
- Where should API keys live? (`.env` in blogging agent repo?)
- How should MCP server be deployed? (local process? service?)

---

## 🎯 Success Metrics

**Week 1 (Oct 20-27):**
- [ ] MCP server working
- [ ] At least ONE publishing integration live
- [ ] Published 1 blog end-to-end via Claude Code

**Week 2 (Oct 28-Nov 3):**
- [ ] All 4 publishing platforms integrated
- [ ] Published 2-3 blogs across all platforms
- [ ] Scheduling system working

**Month 1 (Nov-Dec):**
- [ ] 8-12 blogs published (2-3/week cadence)
- [ ] Portfolio demonstrates active technical writing
- [ ] System mentioned in Anthropic interview

---

## 💡 Builder Impact

**What This Proves to Anthropic:**
1. **System Design:** Built production-grade multi-agent system
2. **Integration Skills:** Connected multiple APIs (LLMs, Substack, social media)
3. **Shipping Bias:** Went from idea → working product
4. **Compounding Value:** Tool that makes you more productive over time
5. **Technical Communication:** Active blog = proof of technical depth

**Portfolio Piece:**
- Live demo: "Hey Claude, write a blog about LangGraph state management"
- Shows end-to-end: generation → refinement → multi-platform publishing
- Demonstrates LangGraph expertise (Anthropic's framework!)

---

## 📝 Session Notes

### Session 1: Oct 20, 2025 (Morning Planning)
- **Status:** Mapped current state vs. desired state
- **Insight:** Content generation works; publishing doesn't
- **Decision:** Build in dedicated workspace, plan here
- **Next Session:** Tonight 9:30 PM - MCP server foundation

### Session 2: Oct 22, 2025 (New Orleans - Morning Planning)
- **Context:** At SWE conference in New Orleans (Wed-Fri)
- **Urgency Clarified:** System blocks daily learning workflow - must ship ASAP
- **Timeline Set:** Ship Phase 1 by Sunday Oct 27
- **Strategy:** 5 hours builder time today, 2.5 hours Fri morning, 4+ hours weekend
- **Other Priorities:** Capstone due next Wed (Oct 29), PS5 due Fri (Oct 24)
- **Decision:** Prioritize MCP system because it unlocks compounding learning
- **Today's Sessions:**
  - 10:40 AM - 12:30 PM: MCP protocol research & design
  - 1:30 PM - 4:30 PM: MCP server design & planning
- **Next Session:** Friday morning Oct 24, 6:30-9:00 AM

---

## 🚀 Next Actions

**Today (Wed Oct 22) - Builder Sessions:**
1. Research MCP protocol documentation thoroughly
2. Design MCP server wrapper architecture
3. Define tool schemas for Claude Code integration
4. Research Substack API (priority platform)
5. Document implementation approach

**Friday Morning (Oct 24):**
1. Start implementing MCP server wrapper
2. Get first tool working from Claude Code
3. Test basic integration

**Weekend (Oct 26-27):**
1. SHIP Phase 1: Working MCP server
2. Implement Substack publishing integration
3. Test end-to-end: voice command → blog generation → publish
4. Document setup for future use

**Tomorrow Session:**
1. Ship first publishing integration
2. Test end-to-end workflow
3. Publish first blog via Claude Code

---

**Last Updated:** Oct 20, 2025, 10:22 AM
**Next Review:** Tonight, 9:30 PM
