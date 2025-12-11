# Instructor Guide
## Applied AI for Software Engineers - 25-Hour Course

This guide provides instructors with everything needed to successfully deliver the Applied AI for Software Engineers course.

---

## Course Overview

- **Duration**: 25 hours
- **Format**: Live online, 50% lecture / 50% hands-on
- **Target Audience**: Software professionals with programming experience
- **Class Size**: Recommended 10-20 students for optimal interaction

---

## Pre-Course Preparation

### 4 Weeks Before Course

#### 1. Technical Setup
- [ ] Set up GitHub organization for the course
- [ ] Create course repository from template
- [ ] Test all lab exercises in fresh environment
- [ ] Verify all API integrations work
- [ ] Prepare backup plans for API outages

#### 2. Student Prerequisites
- [ ] Send enrollment confirmation with prerequisites
- [ ] Share pre-course survey to assess skill levels
- [ ] Provide reading list (optional):
  - "Attention Is All You Need" paper
  - OpenAI API documentation
  - Anthropic Claude documentation

#### 3. Administrative
- [ ] Create Discord/Slack workspace
- [ ] Set up breakout rooms in video conferencing tool
- [ ] Prepare attendance tracking
- [ ] Create feedback forms for each module

### 2 Weeks Before Course

#### 1. Student Communications
- [ ] Send welcome email with:
  - Course agenda
  - Zoom/meeting links
  - Setup instructions
  - Required accounts list
  - API credit information

#### 2. API Credits & Accounts
- [ ] Distribute API credits or provide billing codes:
  - OpenAI: $25-30 per student
  - Anthropic: $25-30 per student
  - Or use organization accounts with rate limiting

#### 3. Materials Distribution
- [ ] Share GitHub repository access
- [ ] Distribute environment setup scripts
- [ ] Share requirements.txt
- [ ] Provide sample datasets

### 1 Week Before Course

#### 1. Setup Verification
- [ ] Host optional "setup help" session
- [ ] Verify students have:
  - Python 3.9+ installed
  - Git installed
  - API keys configured
  - Virtual environment created
  - All dependencies installed

#### 2. Final Preparations
- [ ] Test screen sharing and recording
- [ ] Prepare lecture slides/notes
- [ ] Review all lab solutions
- [ ] Prepare live coding examples
- [ ] Set up live code editor (VS Code Live Share recommended)

---

## Course Delivery Schedule

### Recommended Schedule (5 Days, 5 Hours/Day)

#### Day 1 (5 hours)
- **Module 1**: AI Fundamentals (3 hrs)
  - 1.5 hrs lecture
  - 1.5 hrs hands-on labs
- **Module 2**: Understanding LLM Architecture (2 hrs)
  - 1 hr lecture
  - 1 hr hands-on labs

#### Day 2 (5 hours)
- **Module 3**: Prompt Engineering Masterclass (5 hrs)
  - Session 3.1: Basic Prompting (1.5 hrs)
  - Session 3.2: Advanced Prompting (2 hrs)
  - Session 3.3: Domain-Specific Prompting (1.5 hrs)

#### Day 3 (5 hours)
- **Module 4**: AI-Powered Development Tools (5 hrs)
  - 2 hrs lecture/demos
  - 3 hrs hands-on practice with different tools

#### Day 4 (5 hours)
- **Module 5**: Building Agentic AI Systems (4 hrs)
  - 1.5 hrs lecture
  - 2.5 hrs building agents
- **Module 6**: AI for Technical Design & Documentation (1 hr)
  - 15 min lecture
  - 45 min hands-on

#### Day 5 (5 hours)
- **Module 6 (continued)**: Technical Design (1 hr)
- **Module 7**: Capstone Project (4 hrs)
  - Project introduction: 30 min
  - Working time: 3 hrs
  - Presentations: 30 min

### Alternative Schedule (10 Half-Days, 2.5 Hours/Day)

Spread over 2 weeks, meeting daily:
- Days 1-2: Modules 1-2
- Days 3-4: Module 3
- Days 5-6: Module 4
- Days 7-8: Module 5
- Days 9-10: Modules 6-7

---

## Teaching Tips by Module

### Module 1: AI Fundamentals

**Learning Objectives**:
- Understand AI evolution
- Recognize bias and hallucinations
- Grasp responsible AI principles

**Teaching Approach**:
- Start with interactive examples
- Use real-world case studies
- Encourage discussion about AI ethics
- Show both successes and failures

**Common Challenges**:
- Students with ML background may find this basic
  - *Solution*: Let them help explain concepts
- Non-technical questions about AI sentience
  - *Solution*: Redirect to capabilities/limitations

**Key Takeaways**:
- AI is a tool, not magic
- Always validate AI outputs
- Consider ethical implications

---

### Module 2: Understanding LLM Architecture

**Learning Objectives**:
- Understand transformers at a high level
- Grasp tokenization and context windows
- Compare different models

**Teaching Approach**:
- Use visualizations for transformers
- Live demos of tokenization
- Hands-on token counting exercises
- Compare model responses in real-time

**Common Challenges**:
- Math-heavy transformer details can overwhelm
  - *Solution*: Focus on intuition, not equations
- Students want to dive too deep into architecture
  - *Solution*: Emphasize practical understanding

**Demos to Prepare**:
- Tiktoken token counting
- Context window limitations
- Model comparison (GPT-4 vs Claude vs Llama)

---

### Module 3: Prompt Engineering Masterclass

**Learning Objectives**:
- Master basic and advanced prompting
- Apply domain-specific techniques
- Build reusable prompt templates

**Teaching Approach**:
- Live prompt iterations
- Before/after comparisons
- Student prompt sharing
- Build a prompt library together

**Common Challenges**:
- Students create vague prompts
  - *Solution*: Emphasize specificity and context
- Expecting perfect first-try prompts
  - *Solution*: Normalize iteration

**Interactive Activities**:
- Prompt improvement competition
- Pair programming on prompts
- Debugging bad prompts
- Creating team prompt library

**Time Management**:
- This module is dense (5 hours)
- Build in breaks every 45 minutes
- Use hands-on exercises to reinforce

---

### Module 4: AI-Powered Development Tools

**Learning Objectives**:
- Use Claude, Copilot, Cursor effectively
- Integrate AI into workflow
- Choose right tool for task

**Teaching Approach**:
- Tool demonstrations
- Live coding with AI assistants
- Compare tools side-by-side
- Student tool exploration

**Common Challenges**:
- Students haven't set up all tools
  - *Solution*: Have backup demos ready
- Overwhelming number of tools
  - *Solution*: Focus on 2-3 primary tools

**Recommended Focus**:
1. Claude (comprehensive capabilities)
2. GitHub Copilot (ubiquity)
3. One other (Cursor or Aider)

**Hands-On Time**:
- Give students 30+ minutes of unstructured exploration
- Circulate and help individually
- Share discoveries with class

---

### Module 5: Building Agentic AI Systems

**Learning Objectives**:
- Understand agent architecture
- Implement tool calling
- Build systems with memory
- Create RAG applications

**Teaching Approach**:
- Build agent incrementally
- Start simple, add complexity
- Live coding with explanation
- Student agent implementations

**Common Challenges**:
- API rate limits during exercises
  - *Solution*: Use caching, implement retries
- Complex LangChain abstractions
  - *Solution*: Show both raw API and LangChain
- Debugging agent behavior
  - *Solution*: Emphasize logging and tracing

**Critical Concepts**:
- Agent loop: perceive → think → act
- Tool selection and execution
- Context management
- Error recovery

**Debugging Tips for Students**:
- Use verbose=True in LangChain
- Log all LLM interactions
- Test tools independently first
- Start with simple tools, add complexity

---

### Module 6: AI for Technical Design & Documentation

**Learning Objectives**:
- Generate documentation automatically
- Create diagrams and mockups
- Maintain documentation quality

**Teaching Approach**:
- Quick demonstrations
- Practical exercises
- Focus on automation workflows

**Time-Saving Tips**:
- This module is short (2 hrs)
- Focus on most useful techniques
- Can be compressed if needed

**Practical Applications**:
- Auto-generate API docs
- Create architecture diagrams from code
- Update documentation on code changes

---

### Module 7: Capstone Project

**Learning Objectives**:
- Apply all course concepts
- Build end-to-end AI system
- Present and explain work

**Teaching Approach**:
- Clear project requirements
- Checkpoints during work time
- Peer feedback
- Brief presentations

**Project Options**:
1. Code Review Assistant
2. Documentation Generator
3. Workflow Automation Agent

**Time Allocation**:
- Project intro: 30 min
- Working time: 3 hrs
- Presentations: 30 min (5 min each)

**Evaluation**:
- Use rubric from course materials
- Focus on learning, not perfection
- Provide constructive feedback
- Highlight creative solutions

**Support During Project**:
- Circulate and check on students
- Help with blockers
- Encourage collaboration
- Prevent scope creep

---

## Handling Common Issues

### Technical Issues

#### API Failures
**Problem**: OpenAI/Anthropic API down during class
**Solution**:
- Have backup examples pre-generated
- Use cached responses for demos
- Switch to alternative provider
- Have offline exercises ready

#### Environment Setup Issues
**Problem**: Student can't get environment working
**Solution**:
- Use GitHub Codespaces as backup
- Pair student with working student
- Have them observe for this session, fix offline
- Provide Docker container alternative

#### Rate Limits
**Problem**: Students hitting API rate limits
**Solution**:
- Implement exponential backoff
- Use caching aggressively
- Provide organization API keys with higher limits
- Stagger exercise execution

### Pedagogical Issues

#### Mixed Skill Levels
**Problem**: Wide range of student experience
**Solution**:
- Pair experienced with beginners
- Provide "stretch goals" for advanced students
- Offer basic and advanced versions of exercises
- Encourage peer teaching

#### Students Falling Behind
**Problem**: Some students not keeping up
**Solution**:
- Offer catch-up sessions
- Provide recorded materials
- Create study groups
- Check in individually

#### Low Engagement
**Problem**: Students not participating
**Solution**:
- Use polls and interactive tools
- Call on specific students
- Use breakout rooms for discussions
- Gamify with friendly competition

### Content Issues

#### Running Over Time
**Problem**: Module taking longer than planned
**Solution**:
- Identify optional content to skip
- Assign some labs as homework
- Reduce number of examples
- Combine similar exercises

#### Topic Too Advanced
**Problem**: Students struggling with concept
**Solution**:
- Slow down and add more examples
- Use simpler analogies
- Break into smaller pieces
- Revisit prerequisites

---

## Assessment & Feedback

### During Course

#### Daily Check-ins
- Quick poll: "Rate your understanding (1-5)"
- "Parking lot" for unanswered questions
- Anonymous feedback forms
- Informal conversations during breaks

#### Lab Assessments
- Circulate during hands-on time
- Check code quality and understanding
- Provide real-time feedback
- Note common issues for group discussion

### End of Course

#### Capstone Evaluation
Use provided rubric:
- Functionality (25 points)
- AI Integration (20 points)
- Tool Use (15 points)
- Code Quality (15 points)
- Error Handling (10 points)
- Documentation (10 points)
- Testing (5 points)

#### Final Survey
Ask students to rate:
- Overall course quality
- Instructor effectiveness
- Hands-on exercises value
- Materials quality
- Pace and difficulty
- What to add/remove
- Would they recommend?

---

## Post-Course

### Follow-Up
- Share course recordings
- Provide certificate of completion
- Share additional resources
- Create alumni channel for continued learning
- Offer 1-on-1 consultation hours (optional)

### Course Improvement
- Review all feedback
- Note which exercises worked best
- Identify content to update
- Track common student challenges
- Update materials for next cohort

### Student Support
- Provide access to Discord/Slack for 30 days
- Share job opportunities
- Connect students with each other
- Offer to be reference/recommendation

---

## Required Instructor Preparation

### Technical Skills
Instructor should be proficient in:
- Python programming
- API usage (REST, authentication)
- Modern development tools (VS Code, Git)
- At least one LLM API (OpenAI or Anthropic)
- Basic prompt engineering

### Course Materials Familiarity
Before teaching, instructor should:
- Complete all hands-on labs personally
- Run all code examples
- Review all prompt templates
- Understand common errors and solutions
- Prepare additional examples

### Soft Skills
- Managing live online sessions
- Troubleshooting technical issues quickly
- Adapting pace to student needs
- Encouraging participation
- Explaining complex concepts simply

---

## Resource Checklist

### Required Tools
- [ ] Zoom/Teams with breakout room capability
- [ ] Screen sharing with annotations
- [ ] Live coding environment (VS Code Live Share)
- [ ] Collaborative whiteboard (Miro, Mural)
- [ ] Polling tool (built-in or Mentimeter)
- [ ] Code sharing (GitHub, Pastebin)

### Course Materials
- [ ] Lecture slides (if using)
- [ ] Code examples repository
- [ ] Sample datasets
- [ ] Exercise solutions
- [ ] Cheat sheets
- [ ] Resource links document

### Student Resources
- [ ] Course outline
- [ ] Setup instructions
- [ ] Prompt templates library
- [ ] Troubleshooting guide
- [ ] Additional reading list
- [ ] Certificate template

---

## Cost Planning

### Per Student Costs

#### Required
- API Usage: $30-50
  - OpenAI API: $15-25
  - Anthropic API: $15-25

#### Optional
- GitHub Copilot: $10/month (often free for students)
- ChatGPT Plus: $20/month (nice to have)
- Claude Pro: $20/month (nice to have)

#### Free Alternatives
- Use API keys instead of subscriptions
- GitHub Education Pack (free Copilot)
- Request educational credits from OpenAI/Anthropic

### Organizational Costs
- Platform/LMS: Varies
- Video conferencing: $15-20/host
- Recording storage: $5-10/month
- Collaboration tools: $0-50/month

### Budget-Friendly Options
- Use free tiers where possible
- Share organization API keys (with rate limits)
- Request bulk educational pricing
- Students can opt for paid tools if they want

---

## Success Metrics

### Student Success Indicators
- 80%+ complete all labs
- 90%+ complete capstone project
- Average understanding rating: 4+/5
- 70%+ would recommend course

### Course Quality Indicators
- Positive feedback on hands-on exercises
- High engagement during labs
- Students build working projects
- Post-course API usage (continued learning)

### Long-Term Impact
- Students integrate AI into daily work
- Students share knowledge with teams
- Requests for advanced course
- Student success stories

---

## Troubleshooting Guide

### "My API key doesn't work"
1. Check if key is correctly set in .env
2. Verify .env is loaded (`load_dotenv()`)
3. Check API key validity on provider dashboard
4. Verify billing/credits available
5. Check for typos or extra spaces

### "Packages won't install"
1. Verify Python version (3.9+)
2. Check virtual environment is activated
3. Upgrade pip: `pip install --upgrade pip`
4. Install packages one-by-one to find culprit
5. Check for conflicting versions

### "Code works for instructor but not for me"
1. Compare Python versions
2. Check package versions: `pip freeze`
3. Verify environment variables
4. Check file paths (absolute vs relative)
5. Review error messages carefully

### "LangChain agent not working"
1. Enable verbose mode: `verbose=True`
2. Check tool definitions are correct
3. Verify LLM can call functions
4. Test tools independently first
5. Review LangChain logs

---

## Additional Resources for Instructors

### Recommended Reading
- "Prompt Engineering Guide" by DAIR.AI
- OpenAI Cookbook (GitHub)
- Anthropic Claude documentation
- LangChain documentation
- "Building LLM Applications" by O'Reilly

### Community Resources
- r/PromptEngineering (Reddit)
- LangChain Discord
- OpenAI Developer Forum
- Anthropic Discord

### Staying Current
- Follow OpenAI, Anthropic blogs
- Subscribe to AI newsletters
- Join AI developer communities
- Attend AI/ML conferences
- Experiment with new models/tools

---

## Contact & Support

### During Course Delivery
- Technical issues: Have backup contact ready
- Content questions: Preparation is key
- Student issues: Be patient and supportive

### After Course
- Provide email for follow-up questions
- Create FAQ based on common questions
- Maintain course materials repository
- Update based on feedback

---

## Conclusion

This course transforms software engineers into AI-powered developers. Success comes from:
- **Hands-on practice**: Theory is important, but practice is essential
- **Real-world applications**: Connect concepts to daily work
- **Supportive environment**: Encourage questions and experimentation
- **Continuous learning**: AI tools evolve rapidly

Remember: You're not just teaching tools, you're changing how students approach software development.

**Good luck, and enjoy teaching this exciting course!** 🚀

---

## Appendix: Quick Reference

### Course GitHub Repository Structure
```
applied-ai-course/
├── README.md
├── requirements.txt
├── setup_environment.sh
├── setup_environment.bat
├── hands_on_outline_and_materials.md
├── prompt_templates_library.md
├── instructor_guide.md
├── module-1-fundamentals/
├── module-2-llm-architecture/
├── module-3-prompt-engineering/
├── module-4-dev-tools/
├── module-5-agentic-systems/
├── module-6-documentation/
├── module-7-capstone/
└── shared-resources/
```

### Important Links Template
Create this document for students:
- Course repository: [URL]
- Discord/Slack: [URL]
- Zoom link: [URL]
- Recordings: [URL]
- OpenAI API: https://platform.openai.com/
- Anthropic API: https://console.anthropic.com/
- GitHub Copilot: https://github.com/features/copilot

### Emergency Contact List
- Technical support: [Contact]
- Instructor: [Email/Phone]
- Course administrator: [Contact]
- API support: [Escalation path]
