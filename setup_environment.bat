@echo off
REM Applied AI for Software Engineers - Windows Environment Setup Script

echo =========================================
echo Applied AI for Software Engineers
echo Environment Setup Script (Windows)
echo =========================================
echo.

REM Check Python
echo Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python not found. Please install Python 3.9 or higher
    pause
    exit /b 1
)

for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYTHON_VERSION=%%i
echo [OK] Python %PYTHON_VERSION% found
echo.

REM Check Node.js
echo Checking Node.js installation...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] Node.js not found. Some CLI tools may not work
) else (
    for /f "tokens=1" %%i in ('node --version') do set NODE_VERSION=%%i
    echo [OK] Node.js %NODE_VERSION% found
)
echo.

REM Check Git
echo Checking Git installation...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git not found. Please install Git
    pause
    exit /b 1
)

for /f "tokens=3" %%i in ('git --version') do set GIT_VERSION=%%i
echo [OK] Git %GIT_VERSION% found
echo.

REM Create project structure
echo Creating project structure...
mkdir applied-ai-course\module-1-fundamentals\datasets 2>nul
mkdir applied-ai-course\module-1-fundamentals\notebooks 2>nul
mkdir applied-ai-course\module-1-fundamentals\exercises 2>nul
mkdir applied-ai-course\module-2-llm-architecture\examples 2>nul
mkdir applied-ai-course\module-2-llm-architecture\exercises 2>nul
mkdir applied-ai-course\module-3-prompt-engineering\prompt-templates 2>nul
mkdir applied-ai-course\module-3-prompt-engineering\exercises 2>nul
mkdir applied-ai-course\module-3-prompt-engineering\solutions 2>nul
mkdir applied-ai-course\module-4-dev-tools\sample-projects 2>nul
mkdir applied-ai-course\module-4-dev-tools\exercises 2>nul
mkdir applied-ai-course\module-5-agentic-systems\starter-code 2>nul
mkdir applied-ai-course\module-5-agentic-systems\exercises 2>nul
mkdir applied-ai-course\module-5-agentic-systems\reference-implementations 2>nul
mkdir applied-ai-course\module-6-documentation\sample-apis 2>nul
mkdir applied-ai-course\module-6-documentation\exercises 2>nul
mkdir applied-ai-course\module-7-capstone\project-templates 2>nul
mkdir applied-ai-course\module-7-capstone\evaluation-rubrics 2>nul
mkdir applied-ai-course\shared-resources\datasets 2>nul
mkdir applied-ai-course\shared-resources\utils 2>nul
mkdir applied-ai-course\shared-resources\config 2>nul

echo [OK] Project structure created
echo.

REM Navigate to project directory
cd applied-ai-course

REM Create virtual environment
echo Setting up Python virtual environment...
python -m venv venv
echo [OK] Virtual environment created
echo.

REM Activate virtual environment
echo Activating virtual environment...
call venv\Scripts\activate.bat

REM Upgrade pip
echo Upgrading pip...
python -m pip install --upgrade pip setuptools wheel
echo [OK] pip upgraded
echo.

REM Install Python dependencies
echo Installing Python dependencies...
echo This may take several minutes...
if exist "..\requirements.txt" (
    pip install -r ..\requirements.txt
    echo [OK] Python dependencies installed
) else (
    echo [WARNING] requirements.txt not found in parent directory
)
echo.

REM Create .env template
echo Creating environment variables template...
(
echo # API Keys - IMPORTANT: Never commit this file to version control!
echo.
echo # OpenAI
echo OPENAI_API_KEY=your_openai_api_key_here
echo OPENAI_ORG_ID=your_org_id_here  # Optional
echo.
echo # Anthropic
echo ANTHROPIC_API_KEY=your_anthropic_api_key_here
echo.
echo # GitHub
echo GITHUB_TOKEN=your_github_token_here
echo.
echo # Hugging Face
echo HUGGINGFACE_TOKEN=your_huggingface_token_here
echo.
echo # LangSmith
echo LANGSMITH_API_KEY=your_langsmith_api_key_here
echo LANGSMITH_PROJECT=applied-ai-course
echo.
echo # Database
echo DATABASE_URL=postgresql://user:password@localhost:5432/ai_course
echo REDIS_URL=redis://localhost:6379
echo.
echo # Application Settings
echo ENV=development
echo DEBUG=true
echo LOG_LEVEL=INFO
) > .env

echo [OK] .env template created
echo.

REM Create .gitignore
echo Creating .gitignore...
(
echo # Python
echo __pycache__/
echo *.py[cod]
echo *$py.class
echo venv/
echo .venv
echo.
echo # Environment
echo .env
echo *.env
echo.
echo # IDEs
echo .vscode/
echo .idea/
echo.
echo # OS
echo Thumbs.db
echo desktop.ini
echo.
echo # Logs
echo *.log
echo.
echo # Databases
echo *.db
echo *.sqlite
echo.
echo # Vector stores
echo chroma_db/
echo.
echo # Models
echo *.bin
echo models/
) > .gitignore

echo [OK] .gitignore created
echo.

REM Create README
echo Creating README...
(
echo # Applied AI for Software Engineers - Course Environment
echo.
echo ## Setup Complete! 🎉
echo.
echo ## Activating the Environment
echo.
echo ```cmd
echo venv\Scripts\activate.bat
echo ```
echo.
echo ## Next Steps
echo.
echo 1. Edit .env file and add your API keys
echo 2. Run: python test_setup.py
echo 3. Start learning!
echo.
echo Happy Learning! 🚀
) > README.md

echo [OK] README created
echo.

echo =========================================
echo Setup Complete! 🎉
echo =========================================
echo.
echo Next steps:
echo 1. Edit .env file and add your API keys
echo 2. Run: python test_setup.py
echo 3. Start Jupyter: jupyter notebook
echo.
echo Virtual environment is ACTIVATED.
echo To deactivate: run 'deactivate'
echo To activate later: venv\Scripts\activate.bat
echo.
echo Happy learning! 🚀
echo.
pause
