#!/bin/bash

# Applied AI for Software Engineers - Environment Setup Script
# This script sets up the complete development environment for the course

set -e  # Exit on error

echo "========================================="
echo "Applied AI for Software Engineers"
echo "Environment Setup Script"
echo "========================================="
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

# Check if running on Windows (Git Bash)
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    IS_WINDOWS=true
else
    IS_WINDOWS=false
fi

# 1. Check Python version
echo "Checking Python installation..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
    PYTHON_MAJOR=$(echo $PYTHON_VERSION | cut -d'.' -f1)
    PYTHON_MINOR=$(echo $PYTHON_VERSION | cut -d'.' -f2)

    if [ "$PYTHON_MAJOR" -ge 3 ] && [ "$PYTHON_MINOR" -ge 9 ]; then
        print_success "Python $PYTHON_VERSION found"
        PYTHON_CMD="python3"
    else
        print_error "Python 3.9+ required, found $PYTHON_VERSION"
        exit 1
    fi
else
    print_error "Python 3 not found. Please install Python 3.9 or higher"
    exit 1
fi

# 2. Check Node.js version
echo "Checking Node.js installation..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version | cut -d'v' -f2)
    NODE_MAJOR=$(echo $NODE_VERSION | cut -d'.' -f1)

    if [ "$NODE_MAJOR" -ge 18 ]; then
        print_success "Node.js $NODE_VERSION found"
    else
        print_warning "Node.js 18+ recommended, found $NODE_VERSION"
    fi
else
    print_warning "Node.js not found. Some CLI tools may not work"
fi

# 3. Check Git
echo "Checking Git installation..."
if command -v git &> /dev/null; then
    GIT_VERSION=$(git --version | cut -d' ' -f3)
    print_success "Git $GIT_VERSION found"
else
    print_error "Git not found. Please install Git"
    exit 1
fi

# 4. Create project structure
echo ""
echo "Creating project structure..."
mkdir -p applied-ai-course/{module-{1..7},shared-resources}
mkdir -p applied-ai-course/module-1-fundamentals/{datasets,notebooks,exercises}
mkdir -p applied-ai-course/module-2-llm-architecture/{examples,exercises}
mkdir -p applied-ai-course/module-3-prompt-engineering/{prompt-templates,exercises,solutions}
mkdir -p applied-ai-course/module-4-dev-tools/{sample-projects,exercises}
mkdir -p applied-ai-course/module-5-agentic-systems/{starter-code,exercises,reference-implementations}
mkdir -p applied-ai-course/module-6-documentation/{sample-apis,exercises}
mkdir -p applied-ai-course/module-7-capstone/{project-templates,evaluation-rubrics}
mkdir -p applied-ai-course/shared-resources/{datasets,utils,config}

print_success "Project structure created"

# 5. Create and activate virtual environment
echo ""
echo "Setting up Python virtual environment..."
cd applied-ai-course

if [ "$IS_WINDOWS" = true ]; then
    $PYTHON_CMD -m venv venv
    source venv/Scripts/activate
else
    $PYTHON_CMD -m venv venv
    source venv/bin/activate
fi

print_success "Virtual environment created and activated"

# 6. Upgrade pip
echo ""
echo "Upgrading pip..."
pip install --upgrade pip setuptools wheel
print_success "pip upgraded"

# 7. Install Python dependencies
echo ""
echo "Installing Python dependencies..."
echo "This may take several minutes..."

if [ -f "../requirements.txt" ]; then
    pip install -r ../requirements.txt
    print_success "Python dependencies installed"
else
    print_warning "requirements.txt not found in parent directory"
fi

# 8. Install Node.js CLI tools (if Node is available)
if command -v npm &> /dev/null; then
    echo ""
    echo "Installing Node.js CLI tools..."

    # Check if user wants to install global packages
    read -p "Install global npm packages? (Claude Code CLI, etc.) [y/N]: " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        npm install -g @anthropic-ai/claude-code
        print_success "Claude Code CLI installed"
    else
        print_info "Skipped global npm packages installation"
    fi
fi

# 9. Create .env template
echo ""
echo "Creating environment variables template..."
cat > .env << 'EOF'
# API Keys - IMPORTANT: Never commit this file to version control!

# OpenAI
OPENAI_API_KEY=your_openai_api_key_here
OPENAI_ORG_ID=your_org_id_here  # Optional

# Anthropic
ANTHROPIC_API_KEY=your_anthropic_api_key_here

# GitHub
GITHUB_TOKEN=your_github_token_here

# Hugging Face
HUGGINGFACE_TOKEN=your_huggingface_token_here

# LangSmith (for tracing/monitoring)
LANGSMITH_API_KEY=your_langsmith_api_key_here
LANGSMITH_PROJECT=applied-ai-course

# Weights & Biases (for experiment tracking)
WANDB_API_KEY=your_wandb_api_key_here

# Database (for exercises)
DATABASE_URL=postgresql://user:password@localhost:5432/ai_course
REDIS_URL=redis://localhost:6379

# Application Settings
ENV=development
DEBUG=true
LOG_LEVEL=INFO
EOF

print_success ".env template created"

# 10. Create .gitignore
echo ""
echo "Creating .gitignore..."
cat > .gitignore << 'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
venv/
env/
ENV/
.venv

# Distribution / packaging
dist/
build/
*.egg-info/

# Jupyter Notebook
.ipynb_checkpoints
*.ipynb_checkpoints

# Environment variables
.env
.env.local
*.env

# API keys and secrets
secrets/
*.pem
*.key

# IDEs
.vscode/
.idea/
*.swp
*.swo
*~

# OS
.DS_Store
Thumbs.db

# Logs
*.log
logs/

# Databases
*.db
*.sqlite
*.sqlite3

# Vector stores
chroma_db/
faiss_index/

# Model files (too large for git)
*.bin
*.safetensors
models/

# Node modules
node_modules/

# Coverage reports
htmlcov/
.coverage
.pytest_cache/

# AI-specific
agent_memory.json
*.cache
EOF

print_success ".gitignore created"

# 11. Create README
echo ""
echo "Creating README..."
cat > README.md << 'EOF'
# Applied AI for Software Engineers - Course Environment

This repository contains all materials, exercises, and resources for the Applied AI for Software Engineers course.

## Setup Complete! 🎉

Your environment is ready for the course.

## Next Steps

1. **Add API Keys**: Edit `.env` file and add your API keys
   ```bash
   nano .env  # or use your preferred editor
   ```

2. **Verify Installation**:
   ```bash
   python -c "import openai, anthropic, langchain; print('All imports successful!')"
   ```

3. **Test OpenAI Connection**:
   ```python
   from openai import OpenAI
   import os
   from dotenv import load_dotenv

   load_dotenv()
   client = OpenAI()

   response = client.chat.completions.create(
       model="gpt-4",
       messages=[{"role": "user", "content": "Hello!"}]
   )
   print(response.choices[0].message.content)
   ```

## Course Structure

```
applied-ai-course/
├── module-1-fundamentals/      # AI basics and responsible AI
├── module-2-llm-architecture/  # Understanding LLMs
├── module-3-prompt-engineering/ # Prompt engineering mastery
├── module-4-dev-tools/         # AI development tools
├── module-5-agentic-systems/   # Building AI agents
├── module-6-documentation/     # AI for docs
├── module-7-capstone/          # Final project
└── shared-resources/           # Common utilities and datasets
```

## Activating the Environment

### Linux/Mac:
```bash
source venv/bin/activate
```

### Windows (Git Bash):
```bash
source venv/Scripts/activate
```

### Windows (PowerShell):
```powershell
.\venv\Scripts\Activate.ps1
```

## Getting Help

- Course documentation: See `hands_on_outline_and_materials.md`
- Issues: Contact your instructor
- API Documentation:
  - OpenAI: https://platform.openai.com/docs
  - Anthropic: https://docs.anthropic.com
  - LangChain: https://python.langchain.com

## Tips

1. Always activate the virtual environment before starting work
2. Never commit `.env` file or API keys
3. Run `pip list` to see installed packages
4. Use `jupyter notebook` to start Jupyter for exercises

Happy Learning! 🚀
EOF

print_success "README created"

# 12. Create a quick test script
echo ""
echo "Creating test script..."
cat > test_setup.py << 'EOF'
#!/usr/bin/env python3
"""Test script to verify course environment setup"""

import sys

def test_imports():
    """Test if all required packages can be imported"""
    print("Testing package imports...\n")

    packages = [
        ("openai", "OpenAI API"),
        ("anthropic", "Anthropic API"),
        ("langchain", "LangChain"),
        ("llama_index", "LlamaIndex"),
        ("chromadb", "ChromaDB"),
        ("fastapi", "FastAPI"),
        ("gradio", "Gradio"),
        ("transformers", "Hugging Face Transformers"),
        ("tiktoken", "Tiktoken"),
        ("pytest", "Pytest"),
    ]

    failed = []
    for package, name in packages:
        try:
            __import__(package)
            print(f"✓ {name}")
        except ImportError:
            print(f"✗ {name} - FAILED")
            failed.append(name)

    print()
    if failed:
        print(f"⚠ {len(failed)} package(s) failed to import:")
        for name in failed:
            print(f"  - {name}")
        return False
    else:
        print("✓ All packages imported successfully!")
        return True

def test_python_version():
    """Check Python version"""
    print("Checking Python version...")
    version = sys.version_info

    if version.major >= 3 and version.minor >= 9:
        print(f"✓ Python {version.major}.{version.minor}.{version.micro}\n")
        return True
    else:
        print(f"✗ Python {version.major}.{version.minor}.{version.micro} (3.9+ required)\n")
        return False

def test_env_file():
    """Check if .env file exists"""
    import os
    print("Checking environment file...")

    if os.path.exists('.env'):
        print("✓ .env file found")

        # Check if keys are set
        from dotenv import load_dotenv
        load_dotenv()

        keys_to_check = ['OPENAI_API_KEY', 'ANTHROPIC_API_KEY']
        unset_keys = []

        for key in keys_to_check:
            value = os.getenv(key)
            if not value or value.startswith('your_'):
                unset_keys.append(key)

        if unset_keys:
            print(f"⚠ The following keys need to be set in .env:")
            for key in unset_keys:
                print(f"  - {key}")
        else:
            print("✓ API keys configured")

        print()
        return True
    else:
        print("✗ .env file not found\n")
        return False

if __name__ == "__main__":
    print("=" * 50)
    print("Applied AI Course - Setup Verification")
    print("=" * 50)
    print()

    results = [
        test_python_version(),
        test_imports(),
        test_env_file()
    ]

    print("=" * 50)
    if all(results):
        print("✓ Setup verification complete!")
        print("Your environment is ready for the course.")
    else:
        print("⚠ Some issues were found.")
        print("Please review the output above and fix any errors.")
    print("=" * 50)
EOF

chmod +x test_setup.py
print_success "Test script created"

# Final instructions
echo ""
echo "========================================="
echo "Setup Complete! 🎉"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Edit .env file and add your API keys:"
echo "   - OpenAI: https://platform.openai.com/api-keys"
echo "   - Anthropic: https://console.anthropic.com/settings/keys"
echo ""
echo "2. Run the test script to verify setup:"
echo "   python test_setup.py"
echo ""
echo "3. Start Jupyter for exercises:"
echo "   jupyter notebook"
echo ""
echo "Virtual environment is ACTIVATED."
echo "Location: $(pwd)/venv"
echo ""
print_info "To deactivate: run 'deactivate'"
print_info "To activate later: source venv/bin/activate"
echo ""
echo "Happy learning! 🚀"
