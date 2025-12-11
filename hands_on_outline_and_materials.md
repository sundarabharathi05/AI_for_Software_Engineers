# Applied AI for Software Engineers - Hands-On Outline & Materials

## Table of Contents
1. [Required Materials & Prerequisites](#required-materials--prerequisites)
2. [Module 1: AI Fundamentals - Hands-On Labs](#module-1-ai-fundamentals---hands-on-labs)
3. [Module 2: Understanding LLM Architecture - Hands-On Labs](#module-2-understanding-llm-architecture---hands-on-labs)
4. [Module 3: Prompt Engineering Masterclass - Hands-On Labs](#module-3-prompt-engineering-masterclass---hands-on-labs)
5. [Module 4: AI-Powered Development Tools - Hands-On Labs](#module-4-ai-powered-development-tools---hands-on-labs)
6. [Module 5: Building Agentic AI Systems - Hands-On Labs](#module-5-building-agentic-ai-systems---hands-on-labs)
7. [Module 6: AI for Technical Design & Documentation - Hands-On Labs](#module-6-ai-for-technical-design--documentation---hands-on-labs)
8. [Module 7: Capstone Project](#module-7-capstone-project)
9. [Assessment Rubrics](#assessment-rubrics)

---

## Required Materials & Prerequisites

### Software & Tools

#### Required Accounts (Free/Paid Tiers)
- **OpenAI Account**: ChatGPT Plus ($20/month recommended) or API access
- **Anthropic Account**: Claude Pro ($20/month recommended) or API access
- **GitHub Account**: For Copilot and code repositories
- **GitHub Copilot**: Individual license ($10/month) or trial
- **Cursor AI**: Free tier or Pro ($20/month)
- **Hugging Face Account**: Free (for model exploration)

#### Development Environment
- **Python 3.9+**: Latest stable version
- **Node.js 18+**: For JavaScript/TypeScript examples
- **Git**: Version control
- **VS Code**: Primary IDE with extensions:
  - GitHub Copilot
  - Python
  - Jupyter
  - REST Client
- **Docker**: For containerized deployments (optional but recommended)

#### Python Libraries
```bash
pip install openai anthropic langchain langchain-community \
    llama-index chromadb faiss-cpu tiktoken python-dotenv \
    requests flask fastapi uvicorn gradio streamlit \
    pytest black pylint
```

#### CLI Tools
- **Claude Code CLI**: `npm install -g @anthropic-ai/claude-code`
- **Aider**: `pip install aider-chat`
- **OpenAI CLI**: `pip install openai-cli`

### Course Materials Repository

**GitHub Repository Structure**:
```
applied-ai-course/
├── module-1-fundamentals/
│   ├── datasets/
│   ├── notebooks/
│   └── exercises/
├── module-2-llm-architecture/
│   ├── examples/
│   └── exercises/
├── module-3-prompt-engineering/
│   ├── prompt-templates/
│   ├── exercises/
│   └── solutions/
├── module-4-dev-tools/
│   ├── sample-projects/
│   └── exercises/
├── module-5-agentic-systems/
│   ├── starter-code/
│   ├── exercises/
│   └── reference-implementations/
├── module-6-documentation/
│   ├── sample-apis/
│   └── exercises/
├── module-7-capstone/
│   ├── project-templates/
│   └── evaluation-rubrics/
└── shared-resources/
    ├── datasets/
    ├── utils/
    └── config/
```

### Sample Datasets & Code Repositories
- **Bug Reports Dataset**: 500+ real GitHub issues for debugging exercises
- **Code Documentation Dataset**: Undocumented Python/JS functions
- **API Specifications**: OpenAPI/Swagger files for documentation exercises
- **Legacy Code Repository**: Real-world refactoring candidates
- **Test Suite Dataset**: Code requiring test generation

### Hardware Requirements
- **Minimum**: 8GB RAM, modern CPU, stable internet (5+ Mbps)
- **Recommended**: 16GB RAM, GPU (for local model experimentation - optional)

---

## Module 1: AI Fundamentals - Hands-On Labs
**Duration: 3 hours (1.5 hrs lecture, 1.5 hrs hands-on)**

### Lab 1.1: Exploring the AI Ecosystem (30 minutes)

**Objective**: Familiarize with different AI models and their capabilities

**Exercise**:
1. **Model Comparison Task**:
   - Create accounts on ChatGPT, Claude, and Hugging Face
   - Test the same prompt across GPT-4, Claude 3.5 Sonnet, and Llama 3
   - Document differences in:
     - Response quality
     - Speed
     - Tone/style
     - Accuracy for code generation

**Prompt to Test**:
```
Write a Python function to implement binary search on a sorted array.
Include error handling and type hints. Explain the time complexity.
```

**Deliverable**: Comparison table with observations

---

### Lab 1.2: Discriminative vs Generative Models (30 minutes)

**Objective**: Understand the difference between model types

**Exercise**:
1. Use a pre-trained classifier (discriminative) from Hugging Face:
   ```python
   from transformers import pipeline

   # Discriminative: Classification
   classifier = pipeline("sentiment-analysis")
   result = classifier("This code review was very helpful!")
   print(result)
   ```

2. Use a generative model to create content:
   ```python
   import openai

   # Generative: Content creation
   response = openai.ChatCompletion.create(
       model="gpt-4",
       messages=[{"role": "user", "content": "Generate a code review comment"}]
   )
   print(response.choices[0].message.content)
   ```

**Deliverable**: Jupyter notebook with examples and explanations

---

### Lab 1.3: Identifying Bias and Hallucinations (30 minutes)

**Objective**: Recognize AI limitations and responsible practices

**Exercise**:
1. **Hallucination Detection**:
   - Ask an LLM to explain a fictional programming framework
   - Document how it "hallucinates" plausible-sounding information

2. **Bias Testing**:
   - Test prompts related to technical roles with different gendered names
   - Analyze differences in responses
   - Example: "Write a bio for Alex, a senior developer" vs "Write a bio for Alexandra, a senior developer"

**Deliverable**: Report documenting findings and mitigation strategies

---

## Module 2: Understanding LLM Architecture - Hands-On Labs
**Duration: 2 hours (1 hr lecture, 1 hr hands-on)**

### Lab 2.1: Token Exploration (30 minutes)

**Objective**: Understand tokenization and its impact on context

**Exercise**:
1. Use OpenAI's tiktoken library:
   ```python
   import tiktoken

   encoding = tiktoken.encoding_for_model("gpt-4")

   code_samples = [
       "def hello(): print('world')",
       "function hello() { console.log('world'); }",
       "Hello, world!",
       "你好世界"  # Different languages
   ]

   for sample in code_samples:
       tokens = encoding.encode(sample)
       print(f"Text: {sample}")
       print(f"Tokens: {len(tokens)}")
       print(f"Token IDs: {tokens}\n")
   ```

2. Calculate context window usage for a typical code file
3. Experiment with different programming languages

**Deliverable**: Analysis of token efficiency across languages

---

### Lab 2.2: Context Window Management (30 minutes)

**Objective**: Learn to work within context limits

**Exercise**:
1. Create a function to calculate remaining context:
   ```python
   def estimate_context_usage(messages, model="gpt-4"):
       encoding = tiktoken.encoding_for_model(model)
       total_tokens = 0

       for msg in messages:
           total_tokens += len(encoding.encode(msg['content']))

       max_tokens = 8192  # GPT-4 limit
       remaining = max_tokens - total_tokens

       return {
           'used': total_tokens,
           'remaining': remaining,
           'percentage': (total_tokens / max_tokens) * 100
       }
   ```

2. Test with a conversation that approaches the limit
3. Implement context summarization strategy

**Deliverable**: Context management utility script

---

## Module 3: Prompt Engineering Masterclass - Hands-On Labs
**Duration: 5 hours (2 hrs lecture, 3 hrs hands-on)**

### Session 3.1: Basic Prompting (1.5 hours)

#### Lab 3.1.1: Zero-Shot vs Few-Shot Comparison (30 minutes)

**Objective**: Compare prompting techniques

**Exercise**:
Test both approaches for converting SQL to Python ORM code

**Zero-Shot**:
```
Convert this SQL query to SQLAlchemy ORM code:
SELECT * FROM users WHERE age > 25 AND status = 'active'
```

**Few-Shot**:
```
Convert SQL to SQLAlchemy ORM code.

Example 1:
SQL: SELECT * FROM products WHERE price > 100
ORM: session.query(Product).filter(Product.price > 100).all()

Example 2:
SQL: SELECT name, email FROM users WHERE active = true
ORM: session.query(User.name, User.email).filter(User.active == True).all()

Now convert:
SQL: SELECT * FROM users WHERE age > 25 AND status = 'active'
```

**Deliverable**: Comparison document with accuracy ratings

---

#### Lab 3.1.2: Chain-of-Thought Reasoning (30 minutes)

**Objective**: Improve complex problem solving

**Exercise**:
Compare standard vs CoT prompting for debugging

**Standard**:
```
Fix this bug:
def calculate_average(numbers):
    return sum(numbers) / len(numbers)

# Error when called with empty list
```

**Chain-of-Thought**:
```
Debug this function step by step:

def calculate_average(numbers):
    return sum(numbers) / len(numbers)

Think through:
1. What inputs could cause problems?
2. What error would occur?
3. How should we handle edge cases?
4. What's the corrected code?

Provide your reasoning for each step.
```

**Deliverable**: Analysis of solution quality differences

---

#### Lab 3.1.3: System Prompts and Role Assignment (30 minutes)

**Objective**: Master system-level prompt configuration

**Exercise**:
Create system prompts for different code review personas

```python
system_prompts = {
    "security_expert": """You are a security-focused code reviewer.
    Prioritize: SQL injection, XSS, authentication flaws, data exposure.
    Be thorough but constructive.""",

    "performance_expert": """You are a performance optimization expert.
    Focus on: algorithmic complexity, memory usage, database queries, caching.
    Suggest specific improvements with metrics.""",

    "readability_expert": """You are a code readability specialist.
    Emphasize: naming conventions, comments, structure, patterns.
    Make code maintainable for junior developers."""
}

# Test each persona on the same code sample
```

**Deliverable**: Review outputs from each persona with analysis

---

### Session 3.2: Advanced Prompting (2 hours)

#### Lab 3.2.1: Structured Output Formatting (40 minutes)

**Objective**: Generate consistent, parseable outputs

**Exercise 1 - JSON Output**:
```python
prompt = """
Analyze this function and return a JSON object with this exact structure:
{
    "function_name": "string",
    "complexity": "O(...)",
    "parameters": ["array of strings"],
    "return_type": "string",
    "issues": ["array of issues"],
    "suggestions": ["array of improvements"]
}

Code to analyze:
def find_duplicates(arr):
    seen = {}
    duplicates = []
    for item in arr:
        if item in seen:
            duplicates.append(item)
        seen[item] = 1
    return duplicates
```

**Exercise 2 - XML Output**:
```python
prompt = """
Generate test cases in XML format:

<test_suite>
    <test_case id="1">
        <name>Test name</name>
        <input>Input description</input>
        <expected>Expected output</expected>
        <edge_case>true/false</edge_case>
    </test_case>
</test_suite>

Generate 5 test cases for: binary_search(arr, target)
```

**Deliverable**: Parser scripts for each format

---

#### Lab 3.2.2: Prompt Chaining and Decomposition (40 minutes)

**Objective**: Break complex tasks into steps

**Exercise**: Create a prompt chain for API development

```python
# Step 1: Requirements Analysis
prompt_1 = """
Analyze this user story and extract technical requirements:
"As a user, I want to upload profile pictures and have them
automatically resized and stored securely."

Output format:
- Functional requirements (list)
- Non-functional requirements (list)
- API endpoints needed (list)
"""

# Step 2: API Design (uses output from Step 1)
prompt_2 = """
Based on these requirements: {requirements_from_step_1}

Design RESTful API endpoints with:
- HTTP method
- Path
- Request body schema
- Response schema
- Status codes
"""

# Step 3: Implementation (uses output from Step 2)
prompt_3 = """
Implement this endpoint using FastAPI: {endpoint_from_step_2}

Include:
- Input validation
- Error handling
- Async/await patterns
- Type hints
"""

# Step 4: Test Generation (uses code from Step 3)
prompt_4 = """
Generate pytest test cases for: {code_from_step_3}

Include:
- Happy path tests
- Edge cases
- Error scenarios
- Fixtures
"""
```

**Deliverable**: Complete prompt chain with sample outputs

---

#### Lab 3.2.3: Constitutional AI Principles (40 minutes)

**Objective**: Build safe, helpful AI interactions

**Exercise**: Create prompts with built-in safeguards

```python
constitutional_prompt = """
You are a code review assistant with these principles:

1. SAFETY: Never suggest code with security vulnerabilities
2. HONESTY: Acknowledge when you're uncertain
3. HELPFULNESS: Provide actionable, specific feedback
4. RESPECT: Assume positive intent, be constructive

Review this authentication code:
[code sample]

If you find critical security issues, explain:
- Why it's dangerous
- What could go wrong
- How to fix it properly

If you're uncertain about edge cases, say so explicitly.
"""
```

**Deliverable**: Prompt template library with constitutional guardrails

---

### Session 3.3: Domain-Specific Prompting (1.5 hours)

#### Lab 3.3.1: Code Generation Best Practices (30 minutes)

**Objective**: Generate production-ready code

**Exercise**: Create a comprehensive code generation prompt

```python
code_gen_prompt = """
Generate a Python class for managing user sessions with these requirements:

CONTEXT:
- Web application with JWT authentication
- Session data stored in Redis
- Python 3.10+, using type hints

REQUIREMENTS:
1. Session creation with user_id and expiration
2. Session validation
3. Session refresh
4. Session termination
5. Handle edge cases (expired, invalid, missing sessions)

CODE STANDARDS:
- Use dataclasses or Pydantic models
- Include comprehensive docstrings
- Add type hints for all methods
- Handle errors explicitly (don't use bare except)
- Follow PEP 8

DELIVERABLES:
1. Complete class implementation
2. Usage example
3. List of required dependencies
4. Environment variables needed

If you make assumptions, state them explicitly.
"""
```

**Deliverable**: Prompt template with quality checklist

---

#### Lab 3.3.2: Debugging and Code Review Prompts (30 minutes)

**Objective**: Effective debugging assistance

**Exercise**: Multi-level debugging prompts

```python
# Level 1: Quick Bug Fix
debug_prompt_quick = """
This code throws an error. Fix it:
[code + error message]
"""

# Level 2: Root Cause Analysis
debug_prompt_detailed = """
Analyze this bug systematically:

CODE:
[code sample]

ERROR:
[full stack trace]

ANALYSIS REQUIRED:
1. Identify the root cause (not just symptoms)
2. Explain why it happens
3. Propose fix with explanation
4. Suggest how to prevent similar bugs
5. Add appropriate tests

Consider:
- Data types and edge cases
- Async/sync issues
- Race conditions
- Resource leaks
"""

# Level 3: Performance Debugging
debug_prompt_performance = """
This code is slow. Profile and optimize:

CODE:
[code sample]

CONTEXT:
- Input size: 10,000 items
- Current time: 5 seconds
- Target time: < 500ms

ANALYZE:
1. Time complexity analysis
2. Bottleneck identification
3. Optimization strategies (with tradeoffs)
4. Refactored code
5. Expected performance gain
"""
```

**Deliverable**: Debugging prompt library for common scenarios

---

#### Lab 3.3.3: Test Case and Documentation Generation (30 minutes)

**Objective**: Automate testing and documentation

**Exercise 1 - Test Generation**:
```python
test_gen_prompt = """
Generate comprehensive pytest test suite for this function:

{function_code}

REQUIREMENTS:
- Test happy path scenarios
- Test edge cases (empty input, null, extremes)
- Test error conditions
- Use pytest fixtures for setup
- Include parameterized tests where applicable
- Add clear assertion messages

COVERAGE TARGET: 100% branch coverage

Format:
- Organize tests by scenario
- Use descriptive test names (test_<scenario>_<expected_result>)
- Add docstrings explaining what each test validates
"""
```

**Exercise 2 - Documentation Generation**:
```python
doc_gen_prompt = """
Generate comprehensive documentation for this API endpoint:

{endpoint_code}

INCLUDE:
1. **Endpoint Summary**: One-line description
2. **Description**: Detailed explanation (2-3 sentences)
3. **Authentication**: Required auth method
4. **Request**:
   - Method and path
   - Headers (with examples)
   - Body schema (JSON)
   - Query parameters
5. **Response**:
   - Success response (200) with example
   - Error responses (400, 401, 404, 500) with examples
6. **Example Usage**:
   - curl command
   - Python requests example
   - JavaScript fetch example
7. **Rate Limiting**: If applicable
8. **Notes**: Edge cases, common issues

Format: OpenAPI 3.0 specification
"""
```

**Deliverable**: Test and documentation templates

---

## Module 4: AI-Powered Development Tools - Hands-On Labs
**Duration: 5 hours (2 hrs lecture, 3 hrs hands-on)**

### Lab 4.1: Claude Web Interface & Projects (45 minutes)

**Objective**: Master Claude's features for development

**Exercise 1 - Claude Projects Setup**:
1. Create a project for a sample application
2. Upload relevant files:
   - `requirements.txt`
   - Database schema
   - API documentation
   - Coding standards document

3. Test context retention across conversations:
   ```
   Session 1: "Review my database schema for normalization issues"
   Session 2: "Generate SQLAlchemy models for the schema we discussed"
   Session 3: "Create migration scripts for these models"
   ```

**Exercise 2 - Artifacts**:
Generate and iterate on code artifacts:
```
Create a FastAPI CRUD endpoint for users.
[Review artifact]
Now add input validation using Pydantic.
[Review updated artifact]
Add comprehensive error handling.
[Review final artifact]
```

**Deliverable**: Project setup guide with best practices

---

### Lab 4.2: Claude Code CLI and API Integration (45 minutes)

**Objective**: Integrate Claude into development workflow

**Exercise 1 - CLI Usage**:
```bash
# Initialize Claude Code in project
claude-code init

# Generate code from CLI
claude-code generate "Create a user authentication middleware"

# Code review from CLI
claude-code review src/auth.py

# Refactor code
claude-code refactor src/legacy.py --goal "modernize to Python 3.10"
```

**Exercise 2 - API Integration**:
```python
import anthropic

client = anthropic.Anthropic(api_key="your-key")

def code_review_assistant(code_file):
    with open(code_file, 'r') as f:
        code = f.read()

    message = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=4096,
        system="You are an expert code reviewer. Focus on security, performance, and maintainability.",
        messages=[{
            "role": "user",
            "content": f"Review this code:\n\n```python\n{code}\n```"
        }]
    )

    return message.content[0].text

# Create a code review automation script
```

**Deliverable**: CLI integration scripts for common tasks

---

### Lab 4.3: GitHub Copilot Optimization (45 minutes)

**Objective**: Maximize Copilot effectiveness

**Exercise 1 - Context Optimization**:
Create files that help Copilot understand your codebase:

```python
# .github/copilot-instructions.md
# Project: User Management API
# Framework: FastAPI
# Database: PostgreSQL with SQLAlchemy
# Auth: JWT tokens
# Code Style: Black formatter, type hints required
# Testing: pytest with >80% coverage
```

**Exercise 2 - Effective Comments**:
```python
# Compare Copilot suggestions with different comment styles

# Style 1: Generic
# Create a function

# Style 2: Specific
# Create a function that validates email addresses using regex,
# returns True if valid, False otherwise, handles None input

# Style 3: Type-hinted
def validate_email(email: str | None) -> bool:
    # Validate email format using regex pattern
    # Return False for None or invalid format
    pass
```

**Exercise 3 - Copilot Labs**:
- Use Copilot to explain complex code
- Generate tests for existing functions
- Translate code between languages

**Deliverable**: Copilot optimization guide

---

### Lab 4.4: Cursor AI and Alternative Tools (45 minutes)

**Objective**: Explore alternative AI coding tools

**Exercise 1 - Cursor AI**:
1. Set up Cursor with your project
2. Use Cmd+K for inline generation:
   - "Add error handling to this function"
   - "Refactor this to use async/await"

3. Use Composer for multi-file edits:
   - "Update all API endpoints to include rate limiting"

**Exercise 2 - Codeium**:
1. Install Codeium in VS Code
2. Compare autocomplete quality with Copilot
3. Test chat feature for code explanation

**Exercise 3 - Comparison**:
Create a comparison matrix:

| Feature | GitHub Copilot | Cursor AI | Codeium | Claude Code |
|---------|---------------|-----------|---------|-------------|
| Code completion | | | | |
| Chat interface | | | | |
| Multi-file editing | | | | |
| Cost | | | | |
| Privacy | | | | |

**Deliverable**: Tool comparison report with recommendations

---

### Lab 4.5: Aider for Git-Aware Coding (45 minutes)

**Objective**: Use Aider for version-controlled development

**Exercise**:
```bash
# Initialize Aider in a git repo
cd your-project
aider

# Practice git-aware edits
/add src/api.py src/models.py
> "Add a new endpoint for user profile updates. Update the User model if needed."

# Review changes
/diff

# Commit changes
/commit "Add user profile update endpoint"

# Undo if needed
/undo

# Practice with multiple files
> "Refactor authentication to use a separate auth service.
   Update all files that import the old auth module."
```

**Advanced Exercise**:
```bash
# Use Aider with architect mode
aider --architect

> "Design and implement a caching layer for API responses.
   Consider Redis integration, cache invalidation, and TTL."
```

**Deliverable**: Aider workflow guide with common commands

---

## Module 5: Building Agentic AI Systems - Hands-On Labs
**Duration: 4 hours (1.5 hrs lecture, 2.5 hrs hands-on)**

### Lab 5.1: Simple Agent vs Chatbot (30 minutes)

**Objective**: Understand agent architecture

**Exercise**: Build both and compare

**Simple Chatbot**:
```python
import openai

def simple_chatbot(message, history=[]):
    history.append({"role": "user", "content": message})

    response = openai.ChatCompletion.create(
        model="gpt-4",
        messages=history
    )

    history.append(response.choices[0].message)
    return response.choices[0].message.content
```

**Simple Agent with Tools**:
```python
import openai
import json

tools = [
    {
        "type": "function",
        "function": {
            "name": "run_tests",
            "description": "Run test suite and return results",
            "parameters": {
                "type": "object",
                "properties": {
                    "test_path": {"type": "string"}
                }
            }
        }
    },
    {
        "type": "function",
        "function": {
            "name": "analyze_code",
            "description": "Static code analysis",
            "parameters": {
                "type": "object",
                "properties": {
                    "file_path": {"type": "string"}
                }
            }
        }
    }
]

def agent_with_tools(message):
    response = openai.ChatCompletion.create(
        model="gpt-4",
        messages=[{"role": "user", "content": message}],
        tools=tools,
        tool_choice="auto"
    )

    # Handle tool calls
    if response.choices[0].message.tool_calls:
        # Execute tools and return results
        pass

    return response
```

**Deliverable**: Comparison document with use cases

---

### Lab 5.2: Tool Use and Function Calling (45 minutes)

**Objective**: Implement robust tool integration

**Exercise**: Create a code assistant with multiple tools

```python
import subprocess
import os

class DevelopmentTools:
    @staticmethod
    def run_tests(test_path: str) -> dict:
        """Run pytest and return results"""
        result = subprocess.run(
            ['pytest', test_path, '-v', '--tb=short'],
            capture_output=True,
            text=True
        )
        return {
            'exit_code': result.returncode,
            'stdout': result.stdout,
            'stderr': result.stderr
        }

    @staticmethod
    def lint_code(file_path: str) -> dict:
        """Run pylint on file"""
        result = subprocess.run(
            ['pylint', file_path],
            capture_output=True,
            text=True
        )
        return {
            'score': parse_pylint_score(result.stdout),
            'issues': result.stdout
        }

    @staticmethod
    def git_status() -> dict:
        """Get git repository status"""
        result = subprocess.run(
            ['git', 'status', '--porcelain'],
            capture_output=True,
            text=True
        )
        return {
            'modified': parse_git_status(result.stdout),
            'branch': get_current_branch()
        }

    @staticmethod
    def search_codebase(query: str) -> list:
        """Search for code patterns using ripgrep"""
        result = subprocess.run(
            ['rg', query, '--json'],
            capture_output=True,
            text=True
        )
        return parse_ripgrep_results(result.stdout)

# Function definitions for OpenAI
function_definitions = [
    {
        "name": "run_tests",
        "description": "Run pytest test suite for specified path",
        "parameters": {
            "type": "object",
            "properties": {
                "test_path": {
                    "type": "string",
                    "description": "Path to test file or directory"
                }
            },
            "required": ["test_path"]
        }
    },
    # Add others...
]

def execute_function(function_name: str, arguments: dict):
    """Execute the requested function"""
    tools = DevelopmentTools()

    function_map = {
        'run_tests': tools.run_tests,
        'lint_code': tools.lint_code,
        'git_status': tools.git_status,
        'search_codebase': tools.search_codebase
    }

    return function_map[function_name](**arguments)

# Agent loop
def development_agent(user_request: str):
    messages = [{"role": "user", "content": user_request}]

    while True:
        response = openai.ChatCompletion.create(
            model="gpt-4",
            messages=messages,
            functions=function_definitions,
            function_call="auto"
        )

        message = response.choices[0].message

        if message.get("function_call"):
            # Execute function
            function_name = message["function_call"]["name"]
            arguments = json.loads(message["function_call"]["arguments"])

            result = execute_function(function_name, arguments)

            # Add function result to messages
            messages.append({
                "role": "function",
                "name": function_name,
                "content": json.dumps(result)
            })
        else:
            # Final response
            return message["content"]
```

**Test Cases**:
```python
# Test 1: Simple tool use
development_agent("Run all tests in tests/unit/")

# Test 2: Multi-step tool use
development_agent("Check git status, run tests on modified files, and lint them")

# Test 3: Decision-making
development_agent("Find all TODO comments in the codebase and create a summary")
```

**Deliverable**: Working tool-use agent with 5+ tools

---

### Lab 5.3: Memory and Context Management (30 minutes)

**Objective**: Implement persistent memory for agents

**Exercise**: Create an agent with conversation memory

```python
from typing import List, Dict
import json
from datetime import datetime

class AgentMemory:
    def __init__(self, storage_path: str = "agent_memory.json"):
        self.storage_path = storage_path
        self.short_term: List[Dict] = []
        self.long_term: Dict = self.load_memory()

    def load_memory(self) -> Dict:
        """Load long-term memory from disk"""
        try:
            with open(self.storage_path, 'r') as f:
                return json.load(f)
        except FileNotFoundError:
            return {
                'user_preferences': {},
                'project_context': {},
                'learned_patterns': [],
                'conversation_summaries': []
            }

    def save_memory(self):
        """Persist long-term memory"""
        with open(self.storage_path, 'w') as f:
            json.dump(self.long_term, f, indent=2)

    def add_message(self, role: str, content: str):
        """Add to short-term memory"""
        self.short_term.append({
            'role': role,
            'content': content,
            'timestamp': datetime.now().isoformat()
        })

    def summarize_conversation(self) -> str:
        """Summarize conversation when context gets too long"""
        # Use LLM to create summary
        summary_prompt = f"""
        Summarize this conversation, focusing on:
        - User's goals and preferences
        - Technical decisions made
        - Context about the codebase
        - Action items

        Conversation:
        {json.dumps(self.short_term, indent=2)}
        """

        # Get summary from LLM
        summary = get_llm_response(summary_prompt)

        # Store in long-term memory
        self.long_term['conversation_summaries'].append({
            'date': datetime.now().isoformat(),
            'summary': summary
        })

        # Clear short-term memory
        self.short_term = []
        self.save_memory()

        return summary

    def get_relevant_context(self, query: str) -> str:
        """Retrieve relevant long-term memories"""
        # Simple keyword matching (could use embeddings for better retrieval)
        relevant = []

        for summary in self.long_term['conversation_summaries']:
            if any(word in summary['summary'].lower() for word in query.lower().split()):
                relevant.append(summary)

        return json.dumps(relevant, indent=2)

# Agent with memory
class MemoryAgent:
    def __init__(self):
        self.memory = AgentMemory()
        self.max_context_tokens = 6000

    def chat(self, user_message: str) -> str:
        # Add user message to memory
        self.memory.add_message('user', user_message)

        # Get relevant long-term context
        context = self.memory.get_relevant_context(user_message)

        # Build messages for LLM
        messages = [
            {
                "role": "system",
                "content": f"Relevant context from previous conversations:\n{context}"
            }
        ] + self.memory.short_term

        # Check if we need to summarize
        total_tokens = estimate_tokens(messages)
        if total_tokens > self.max_context_tokens:
            summary = self.memory.summarize_conversation()
            messages = [
                {
                    "role": "system",
                    "content": f"Previous conversation summary:\n{summary}"
                },
                {"role": "user", "content": user_message}
            ]

        # Get response
        response = get_llm_response(messages)
        self.memory.add_message('assistant', response)

        return response
```

**Deliverable**: Memory-enabled agent with persistence

---

### Lab 5.4: Building with LangChain (45 minutes)

**Objective**: Use LangChain for agent development

**Exercise**: Create a development assistant with LangChain

```python
from langchain.agents import initialize_agent, Tool
from langchain.agents import AgentType
from langchain.chat_models import ChatOpenAI
from langchain.memory import ConversationBufferMemory
from langchain.tools import StructuredTool

# Define tools
def run_pytest(test_path: str) -> str:
    """Run pytest and return results"""
    result = subprocess.run(['pytest', test_path, '-v'], capture_output=True, text=True)
    return result.stdout

def search_code(pattern: str) -> str:
    """Search codebase for pattern"""
    result = subprocess.run(['rg', pattern], capture_output=True, text=True)
    return result.stdout

def get_git_diff() -> str:
    """Get current git diff"""
    result = subprocess.run(['git', 'diff'], capture_output=True, text=True)
    return result.stdout

# Create LangChain tools
tools = [
    Tool(
        name="RunTests",
        func=run_pytest,
        description="Run pytest tests. Input should be a test file path or directory."
    ),
    Tool(
        name="SearchCode",
        func=search_code,
        description="Search codebase for a pattern using ripgrep. Input should be a search pattern."
    ),
    Tool(
        name="GitDiff",
        func=get_git_diff,
        description="Get the current git diff to see uncommitted changes."
    )
]

# Initialize agent
llm = ChatOpenAI(model="gpt-4", temperature=0)
memory = ConversationBufferMemory(memory_key="chat_history", return_messages=True)

agent = initialize_agent(
    tools,
    llm,
    agent=AgentType.CHAT_CONVERSATIONAL_REACT_DESCRIPTION,
    memory=memory,
    verbose=True,
    handle_parsing_errors=True
)

# Test the agent
if __name__ == "__main__":
    print(agent.run("Show me all the changes in the current branch, then run tests on modified files."))
```

**Advanced Exercise - Custom Agent**:
```python
from langchain.agents import BaseSingleActionAgent
from typing import List, Tuple, Any, Union

class CodeReviewAgent(BaseSingleActionAgent):
    """Custom agent for code review workflow"""

    @property
    def input_keys(self):
        return ["input"]

    def plan(self, intermediate_steps: List[Tuple[Any, str]], **kwargs: Any) -> Union[Any, str]:
        """Decide what to do next"""
        # Custom planning logic for code review
        if not intermediate_steps:
            return ("GitDiff", {})

        last_tool, last_output = intermediate_steps[-1]

        if last_tool == "GitDiff" and last_output:
            # Parse diff to find changed files
            return ("RunTests", {"test_path": "tests/"})

        if last_tool == "RunTests":
            # Analyze test results
            return ("AnalyzeResults", {"results": last_output})

        return "Code review complete!"
```

**Deliverable**: LangChain-based development assistant

---

### Lab 5.5: RAG Implementation (30 minutes)

**Objective**: Implement retrieval-augmented generation for code Q&A

**Exercise**: Build a codebase Q&A system

```python
from langchain.embeddings import OpenAIEmbeddings
from langchain.vectorstores import Chroma
from langchain.text_splitter import RecursiveCharacterTextSplitter
from langchain.chains import RetrievalQA
from langchain.chat_models import ChatOpenAI
import os

class CodebaseRAG:
    def __init__(self, codebase_path: str):
        self.codebase_path = codebase_path
        self.embeddings = OpenAIEmbeddings()
        self.vectorstore = None
        self.qa_chain = None

    def index_codebase(self):
        """Index all code files in the codebase"""
        documents = []

        # Walk through codebase
        for root, dirs, files in os.walk(self.codebase_path):
            # Skip common ignore patterns
            dirs[:] = [d for d in dirs if d not in ['.git', 'node_modules', '__pycache__', 'venv']]

            for file in files:
                if file.endswith(('.py', '.js', '.ts', '.java', '.go')):
                    file_path = os.path.join(root, file)

                    with open(file_path, 'r', encoding='utf-8') as f:
                        try:
                            content = f.read()
                            documents.append({
                                'content': content,
                                'metadata': {
                                    'file_path': file_path,
                                    'language': file.split('.')[-1]
                                }
                            })
                        except:
                            pass

        # Split documents into chunks
        text_splitter = RecursiveCharacterTextSplitter(
            chunk_size=1000,
            chunk_overlap=200,
            separators=['\n\n', '\n', ' ', '']
        )

        splits = []
        for doc in documents:
            chunks = text_splitter.split_text(doc['content'])
            for chunk in chunks:
                splits.append({
                    'content': chunk,
                    'metadata': doc['metadata']
                })

        # Create vector store
        texts = [s['content'] for s in splits]
        metadatas = [s['metadata'] for s in splits]

        self.vectorstore = Chroma.from_texts(
            texts=texts,
            embedding=self.embeddings,
            metadatas=metadatas,
            persist_directory="./chroma_db"
        )

        # Create QA chain
        llm = ChatOpenAI(model="gpt-4", temperature=0)
        self.qa_chain = RetrievalQA.from_chain_type(
            llm=llm,
            chain_type="stuff",
            retriever=self.vectorstore.as_retriever(search_kwargs={"k": 5}),
            return_source_documents=True
        )

    def query(self, question: str) -> dict:
        """Query the codebase"""
        if not self.qa_chain:
            raise ValueError("Codebase not indexed. Call index_codebase() first.")

        result = self.qa_chain({"query": question})

        return {
            'answer': result['result'],
            'sources': [doc.metadata['file_path'] for doc in result['source_documents']]
        }

# Usage
if __name__ == "__main__":
    rag = CodebaseRAG("./src")
    rag.index_codebase()

    # Query the codebase
    result = rag.query("How is user authentication implemented?")
    print(f"Answer: {result['answer']}")
    print(f"Sources: {result['sources']}")
```

**Advanced Exercise - Hybrid Search**:
```python
# Combine keyword search with semantic search
def hybrid_search(query: str, vectorstore, k=5):
    # Semantic search
    semantic_results = vectorstore.similarity_search(query, k=k)

    # Keyword search (using ripgrep)
    keyword_results = subprocess.run(
        ['rg', query, '--json'],
        capture_output=True,
        text=True
    )

    # Merge and rank results
    combined_results = merge_and_rank(semantic_results, keyword_results)
    return combined_results
```

**Deliverable**: Working RAG system for codebase Q&A

---

## Module 6: AI for Technical Design & Documentation - Hands-On Labs
**Duration: 2 hours (45 min lecture, 1.25 hrs hands-on)**

### Lab 6.1: Automated API Documentation (30 minutes)

**Objective**: Generate comprehensive API docs from code

**Exercise**: Create auto-documentation pipeline

```python
import ast
import inspect
from typing import get_type_hints

def generate_api_docs(module_path: str) -> str:
    """Generate OpenAPI documentation from FastAPI code"""

    prompt = f"""
    Analyze this FastAPI code and generate complete OpenAPI 3.0 documentation:

    {read_file(module_path)}

    For each endpoint, include:
    1. Summary and description
    2. Request parameters (path, query, body)
    3. Response schemas with examples
    4. Status codes and error responses
    5. Authentication requirements
    6. Rate limiting information

    Output as valid OpenAPI 3.0 YAML.
    """

    return get_llm_response(prompt)

def generate_function_docs(function_code: str) -> str:
    """Generate comprehensive docstrings"""

    prompt = f"""
    Generate a comprehensive docstring for this function:

    {function_code}

    Use Google-style docstrings with:
    - One-line summary
    - Detailed description
    - Args section with types
    - Returns section
    - Raises section
    - Examples section

    Example format:
    '''
    Summary in one line.

    Detailed description here. Can be multiple sentences
    explaining what the function does, why it exists, and
    how it should be used.

    Args:
        param1 (type): Description of param1
        param2 (type): Description of param2

    Returns:
        type: Description of return value

    Raises:
        ValueError: When input is invalid
        TypeError: When type is wrong

    Examples:
        >>> function_name(arg1, arg2)
        expected_output
    '''
    """

    return get_llm_response(prompt)

# Batch documentation generator
def document_project(project_path: str):
    """Generate documentation for entire project"""

    for file in find_python_files(project_path):
        code = read_file(file)

        # Generate docs
        docs = generate_api_docs(file)

        # Update file with docstrings
        update_docstrings(file, docs)

        print(f"Documented: {file}")
```

**Deliverable**: Automated documentation tool

---

### Lab 6.2: Code Commenting Strategies (30 minutes)

**Objective**: Add intelligent, helpful comments

**Exercise**: Create smart commenting tool

```python
def analyze_and_comment(code: str) -> str:
    """Add intelligent comments to code"""

    prompt = f"""
    Add helpful comments to this code. Follow these rules:

    GOOD COMMENTS:
    - Explain WHY, not WHAT
    - Document non-obvious decisions
    - Explain complex algorithms
    - Note important edge cases
    - Reference tickets/issues for context

    BAD COMMENTS:
    - Restating what the code does
    - Commenting obvious code
    - Outdated information
    - Commented-out code

    Code to comment:
    {code}

    Return the code with comments added only where they add value.
    """

    return get_llm_response(prompt)

# Example use cases
test_code = """
def calculate_price(items, discount_code=None):
    total = sum(item.price for item in items)

    if discount_code:
        discount = get_discount(discount_code)
        if discount.min_purchase <= total:
            total -= discount.amount

    tax = total * 0.0875
    return total + tax
"""

commented_code = analyze_and_comment(test_code)
```

**Deliverable**: Smart commenting tool with examples

---

### Lab 6.3: Image Generation for Prototypes (30 minutes)

**Objective**: Use AI for quick mockups and diagrams

**Exercise**: Generate architecture diagrams and UI mockups

```python
# Using DALL-E for UI mockups
import openai

def generate_ui_mockup(description: str) -> str:
    """Generate UI mockup image"""

    response = openai.Image.create(
        prompt=f"""
        UI mockup for a web application:
        {description}

        Style: Clean, modern, professional
        Layout: Desktop web interface
        Include: Navigation, main content area, sidebar
        Color scheme: Professional blues and grays
        """,
        n=1,
        size="1024x1024"
    )

    return response['data'][0]['url']

# Using Claude for Mermaid diagrams
def generate_architecture_diagram(description: str) -> str:
    """Generate Mermaid diagram code"""

    prompt = f"""
    Create a Mermaid diagram for this architecture:

    {description}

    Use appropriate diagram type (flowchart, sequence, class, etc.)
    Make it clear and well-organized.

    Return only the Mermaid code, no explanations.
    """

    return get_llm_response(prompt)

# Example usage
ui_description = """
Dashboard for developer metrics showing:
- Code commits chart (last 30 days)
- Pull request status cards
- Test coverage gauge
- Build status timeline
"""

mockup_url = generate_ui_mockup(ui_description)

architecture_description = """
Microservices architecture with:
- API Gateway
- Auth Service
- User Service
- Order Service
- PostgreSQL databases
- Redis cache
- Message queue (RabbitMQ)
"""

diagram = generate_architecture_diagram(architecture_description)
print(diagram)
```

**Deliverable**: Prototype generation toolkit

---

## Module 7: Capstone Project
**Duration: 4 hours**

### Capstone: Build a Custom Development Assistant

**Objective**: Apply all course concepts in a real-world project

**Project Options** (Choose one):

#### Option 1: AI-Powered Code Review Assistant
Build a tool that:
- Analyzes pull requests automatically
- Checks for security issues, performance problems, and style violations
- Generates comprehensive review comments
- Suggests improvements with code examples
- Integrates with GitHub/GitLab

**Requirements**:
- Use Claude or GPT-4 API
- Implement tool calling for static analysis (pylint, eslint)
- Create structured review output
- Handle multiple programming languages
- Include configuration file for review standards

**Starter Code**:
```python
class CodeReviewAssistant:
    def __init__(self, repo_path: str):
        self.repo = repo_path
        self.llm = initialize_llm()
        self.tools = [lint_tool, security_scan_tool, complexity_analyzer]

    def review_pull_request(self, pr_number: int) -> dict:
        """Review a PR and generate feedback"""
        # Get PR diff
        # Analyze changes
        # Run tools
        # Generate review
        # Post comments
        pass

    def analyze_file(self, file_path: str) -> dict:
        """Deep analysis of a single file"""
        pass

    def suggest_improvements(self, code: str, language: str) -> list:
        """Generate improvement suggestions"""
        pass
```

---

#### Option 2: Intelligent Documentation Generator
Build a tool that:
- Scans codebase and generates comprehensive docs
- Creates API documentation (OpenAPI/Swagger)
- Generates README files with usage examples
- Creates architecture diagrams
- Maintains documentation consistency

**Requirements**:
- Index entire codebase with RAG
- Generate multiple documentation formats
- Create interactive examples
- Update docs automatically on code changes
- Support multiple programming languages

---

#### Option 3: Development Workflow Automation Agent
Build an agent that:
- Monitors git repositories
- Runs tests on code changes
- Generates test cases for new code
- Creates deployment scripts
- Manages TODO/issue tracking
- Sends notifications on failures

**Requirements**:
- Implement agent with memory
- Use multiple tools (git, pytest, docker)
- Create background job scheduling
- Integrate with Slack/Discord
- Include error recovery mechanisms

---

### Capstone Evaluation Rubric

| Criterion | Points | Requirements |
|-----------|--------|--------------|
| **Functionality** | 25 | All core features work correctly |
| **AI Integration** | 20 | Effective use of LLM with good prompts |
| **Tool Use** | 15 | Proper implementation of function calling |
| **Code Quality** | 15 | Clean, documented, well-structured code |
| **Error Handling** | 10 | Robust error handling and fallbacks |
| **Documentation** | 10 | README, usage guide, API docs |
| **Testing** | 5 | Unit tests with >70% coverage |
| **Total** | 100 | |

---

## Assessment Rubrics

### Lab Exercise Rubric (Per Module)

| Criterion | Excellent (4) | Good (3) | Satisfactory (2) | Needs Work (1) |
|-----------|---------------|----------|------------------|----------------|
| **Completion** | All exercises completed with extra exploration | All required exercises completed | Most exercises completed | Many exercises incomplete |
| **Understanding** | Demonstrates deep understanding through experiments | Shows solid understanding | Basic understanding evident | Misunderstandings present |
| **Code Quality** | Clean, efficient, well-documented | Good code with minor issues | Functional but messy | Poor code quality |
| **Creativity** | Goes beyond requirements with innovative solutions | Adds some personal touches | Follows instructions exactly | Minimal effort |

### Final Capstone Detailed Rubric

#### Functionality (25 points)
- **25-22**: All features implemented, works flawlessly, exceeds requirements
- **21-18**: All core features work with minor bugs
- **17-14**: Most features work, some significant bugs
- **13-0**: Many features broken or missing

#### AI Integration (20 points)
- **20-18**: Excellent prompts, optimal model selection, creative AI use
- **17-14**: Good prompts, appropriate model use
- **13-10**: Basic AI integration, could be improved
- **9-0**: Poor AI integration or misuse

#### Tool Use (15 points)
- **15-13**: Multiple tools integrated seamlessly with proper error handling
- **12-10**: Tools work correctly
- **9-7**: Basic tool integration with issues
- **6-0**: Tools poorly implemented or missing

#### Code Quality (15 points)
- **15-13**: Production-ready code, follows best practices
- **12-10**: Good code with minor style issues
- **9-7**: Functional but needs refactoring
- **6-0**: Poor code organization and style

#### Error Handling (10 points)
- **10-9**: Comprehensive error handling, graceful failures, user-friendly messages
- **8-7**: Good error handling for common cases
- **6-5**: Basic error handling
- **4-0**: Poor or missing error handling

#### Documentation (10 points)
- **10-9**: Comprehensive docs, usage examples, architecture explanation
- **8-7**: Good README and basic docs
- **6-5**: Minimal documentation
- **4-0**: Poor or missing docs

#### Testing (5 points)
- **5**: >80% coverage, good test cases
- **4**: >60% coverage
- **3**: >40% coverage
- **2-0**: Minimal or no tests

---

## Additional Resources for Instructors

### Lab Environment Setup Script

```bash
#!/bin/bash
# setup_course_environment.sh

echo "Setting up Applied AI for Software Engineers lab environment..."

# Create project structure
mkdir -p applied-ai-course/{module-{1..7},shared-resources}

# Install Python dependencies
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

# Install Node.js dependencies
npm install -g @anthropic-ai/claude-code

# Clone course materials
git clone https://github.com/your-org/applied-ai-course-materials.git

# Setup API keys (template)
cat > .env << EOF
OPENAI_API_KEY=your_key_here
ANTHROPIC_API_KEY=your_key_here
GITHUB_TOKEN=your_token_here
EOF

echo "Environment setup complete!"
echo "Please update .env with your API keys"
```

### Course Materials Checklist

#### Pre-Course Setup
- [ ] Create GitHub organization for course
- [ ] Setup shared repository with all materials
- [ ] Distribute API credits/keys to students
- [ ] Test all lab exercises on fresh environment
- [ ] Prepare backup datasets
- [ ] Setup Discord/Slack for student support

#### Week Before Course
- [ ] Send environment setup instructions
- [ ] Verify all students have required accounts
- [ ] Test video conferencing setup
- [ ] Prepare breakout rooms for labs
- [ ] Review all lab solutions

#### During Course
- [ ] Monitor API usage and costs
- [ ] Collect feedback after each module
- [ ] Track lab completion rates
- [ ] Provide 1-on-1 help during labs
- [ ] Share additional resources as needed

#### Post-Course
- [ ] Evaluate capstone projects
- [ ] Provide individual feedback
- [ ] Share course recordings/materials
- [ ] Conduct final survey
- [ ] Offer continued support channel

---

## Estimated Costs

### Per Student Costs

| Item | Cost | Notes |
|------|------|-------|
| **API Usage** | | |
| OpenAI API | $15-25 | For ~25 hrs of course work |
| Anthropic API | $15-25 | Alternative/additional |
| **Subscriptions** | | |
| ChatGPT Plus | $20 | Monthly (optional) |
| Claude Pro | $20 | Monthly (optional) |
| GitHub Copilot | $10 | Monthly |
| Cursor Pro | $20 | Monthly (optional) |
| **Total Estimate** | $50-80 | For course duration |

### Bulk/Educational Pricing
- Contact OpenAI/Anthropic for educational credits
- GitHub Education Pack (free Copilot for students)
- Bulk API credit purchases

---

## Sample Dataset Descriptions

### 1. Bug Reports Dataset
- **Size**: 500 GitHub issues
- **Languages**: Python, JavaScript, Java
- **Categories**: Security, performance, logic, UI
- **Format**: JSON with code snippets, error messages, descriptions
- **Use Cases**: Debugging prompts, root cause analysis

### 2. Undocumented Code Dataset
- **Size**: 200 functions/classes
- **Languages**: Python, TypeScript
- **Complexity**: Simple to complex
- **Format**: Source files
- **Use Cases**: Documentation generation, code explanation

### 3. Code Review Dataset
- **Size**: 100 pull requests
- **Quality**: Mix of good and problematic code
- **Issues**: Security, performance, style, logic
- **Format**: Git patches
- **Use Cases**: Code review exercises

### 4. API Specifications
- **Count**: 20 REST APIs
- **Format**: OpenAPI 3.0
- **Completeness**: Varies (for documentation practice)
- **Use Cases**: API documentation, client generation

---

This comprehensive hands-on outline provides everything needed to deliver the "Applied AI for Software Engineers" course with practical, real-world exercises that software professionals can immediately apply in their work.
