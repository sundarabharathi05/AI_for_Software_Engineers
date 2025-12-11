# Prompt Templates Library
## Applied AI for Software Engineers

This library contains reusable, production-ready prompt templates for common software engineering tasks. Each template includes variables (in `{curly_braces}`) that should be replaced with your specific context.

---

## Table of Contents

1. [Code Generation](#code-generation)
2. [Code Review](#code-review)
3. [Debugging](#debugging)
4. [Testing](#testing)
5. [Documentation](#documentation)
6. [Refactoring](#refactoring)
7. [Architecture & Design](#architecture--design)
8. [API Development](#api-development)
9. [Security Analysis](#security-analysis)
10. [Performance Optimization](#performance-optimization)

---

## Code Generation

### 1. Function/Method Generation

```
Generate a {language} function that {description_of_functionality}.

REQUIREMENTS:
- Function name: {function_name}
- Parameters: {list_parameters_with_types}
- Return type: {return_type}
- Include type hints/annotations
- Add comprehensive docstring/comments
- Handle edge cases: {list_edge_cases}
- Error handling: {error_handling_strategy}

CONSTRAINTS:
- Follow {coding_standard} style guide
- Maximum complexity: {complexity_limit}
- Performance target: {performance_requirement}

CONTEXT:
{any_relevant_context_about_the_codebase}

Provide:
1. Complete function implementation
2. Usage example
3. Any required imports/dependencies
```

**Example:**
```
Generate a Python function that validates email addresses with custom domain restrictions.

REQUIREMENTS:
- Function name: validate_corporate_email
- Parameters: email (str), allowed_domains (List[str])
- Return type: Tuple[bool, Optional[str]] (valid, error_message)
- Include type hints
- Add comprehensive docstring
- Handle edge cases: None input, empty string, invalid format, case sensitivity
- Error handling: Return descriptive error messages, don't raise exceptions

CONSTRAINTS:
- Follow PEP 8 style guide
- Maximum complexity: O(1)
- No external dependencies beyond standard library

CONTEXT:
This will be used in a user registration system where we only allow corporate email addresses from specific domains.

Provide:
1. Complete function implementation
2. Usage example with test cases
3. Required imports
```

---

### 2. Class/Module Generation

```
Create a {language} class for {purpose}.

ARCHITECTURE:
- Class name: {class_name}
- Inheritance: {parent_classes_or_interfaces}
- Design pattern: {pattern_name}
- Dependencies: {list_dependencies}

FUNCTIONALITY:
{detailed_list_of_methods_and_properties}

REQUIREMENTS:
- Include constructor/initialization
- Add property getters/setters as needed
- Implement {specific_interfaces_or_protocols}
- Thread-safe: {yes/no}
- Singleton: {yes/no}

CODE STANDARDS:
- {language} version: {version}
- Style guide: {style_guide}
- Documentation: {docstring_format}
- Type hints: Required

ADDITIONAL:
- Include usage example
- Add any necessary helper methods
- Consider extensibility
```

---

### 3. Data Model/Schema Generation

```
Generate a {framework} data model for {entity_name}.

FIELDS:
{list_each_field_with_type_and_constraints}

RELATIONSHIPS:
{describe_relationships_to_other_models}

REQUIREMENTS:
- Database: {database_type}
- ORM: {orm_framework}
- Include validation logic
- Add indexes for: {fields_to_index}
- Unique constraints: {unique_fields}
- Default values: {fields_with_defaults}

METHODS:
- CRUD operations: {yes/no}
- Custom methods: {list_custom_methods}
- Serialization: {JSON/XML/etc}

PROVIDE:
1. Complete model class
2. Migration script (if applicable)
3. Example usage
4. Sample data
```

---

## Code Review

### 4. Comprehensive Code Review

```
Review this {language} code for a {type_of_review} review.

CODE:
{paste_code_here}

FOCUS AREAS:
- Security vulnerabilities (OWASP Top 10)
- Performance bottlenecks
- Code maintainability
- Best practices adherence
- Potential bugs

CONTEXT:
- Project type: {web_app/library/cli/etc}
- Team size: {size}
- Code maturity: {new/legacy/refactored}
- Performance requirements: {requirements}

REVIEW FORMAT:
For each issue found:
1. **Severity**: Critical/High/Medium/Low
2. **Category**: Security/Performance/Maintainability/Bug
3. **Location**: Line number(s)
4. **Issue**: Clear description of the problem
5. **Why it matters**: Impact and consequences
6. **Recommendation**: Specific fix with code example
7. **Alternative approaches**: If applicable

Also provide:
- Overall code quality score (1-10)
- Summary of strengths
- Priority ranking of issues to fix
```

---

### 5. Security-Focused Review

```
Perform a security audit of this {language} code.

CODE:
{paste_code_here}

CHECK FOR:
- SQL Injection vulnerabilities
- Cross-Site Scripting (XSS)
- Cross-Site Request Forgery (CSRF)
- Authentication/Authorization flaws
- Sensitive data exposure
- XML External Entities (XXE)
- Insecure deserialization
- Security misconfiguration
- Using components with known vulnerabilities
- Insufficient logging & monitoring
- Input validation issues
- Hardcoded secrets/credentials
- Cryptographic failures

CONTEXT:
- Framework: {framework}
- Authentication method: {auth_method}
- Data sensitivity: {low/medium/high}
- Compliance requirements: {GDPR/HIPAA/PCI-DSS/etc}

For each vulnerability:
1. Severity (CVSS score if applicable)
2. CWE reference
3. Vulnerable code section
4. Attack scenario
5. Remediation with secure code example
6. Prevention strategy
```

---

## Debugging

### 6. Error Diagnosis

```
Debug this error systematically.

CODE:
{paste_code_that_has_error}

ERROR MESSAGE:
{full_error_message_and_stack_trace}

ENVIRONMENT:
- Language/Framework: {details}
- Version: {version}
- Operating System: {os}
- Dependencies: {relevant_dependencies}

CONTEXT:
- When does it occur: {always/intermittent/specific_conditions}
- What changed recently: {recent_changes}
- Expected behavior: {what_should_happen}
- Actual behavior: {what_actually_happens}

ANALYSIS REQUIRED:
1. **Root Cause**: Identify the fundamental issue (not symptoms)
2. **Why it happens**: Explain the mechanism
3. **Reproduction steps**: Minimal steps to reproduce
4. **Proposed fix**: Code changes with explanation
5. **Prevention**: How to avoid similar issues
6. **Tests**: Suggested tests to catch this type of bug

Consider:
- Data type issues
- Null/undefined/None handling
- Race conditions
- Resource leaks
- Edge cases
- Configuration issues
```

---

### 7. Performance Debugging

```
Analyze and optimize this slow code.

CODE:
{paste_code_here}

PERFORMANCE DATA:
- Current execution time: {time}
- Input size: {size}
- Target execution time: {target}
- Bottleneck location: {if_known}

PROFILING INFO (if available):
{paste_profiling_output}

ANALYZE:
1. **Time Complexity**: Current Big O notation
2. **Space Complexity**: Memory usage analysis
3. **Bottlenecks**: Identify slow operations
4. **Optimization Strategies**: List potential improvements with expected gains
5. **Optimized Code**: Refactored implementation
6. **Tradeoffs**: Any downsides to optimizations
7. **Benchmark Plan**: How to measure improvements

CONSTRAINTS:
- Memory limit: {limit}
- Must maintain: {correctness_constraints}
- Can change: {what_can_be_modified}
```

---

## Testing

### 8. Unit Test Generation

```
Generate comprehensive unit tests for this {language} code.

CODE TO TEST:
{paste_code_here}

TESTING FRAMEWORK: {pytest/jest/junit/etc}

TEST REQUIREMENTS:
- Coverage target: {percentage}%
- Test happy path scenarios
- Test edge cases: {list_edge_cases}
- Test error conditions
- Mock external dependencies: {list_dependencies_to_mock}
- Use fixtures for: {setup_requirements}

TEST STRUCTURE:
- Organize tests by: {scenario/method/feature}
- Naming convention: test_{scenario}_{expected_result}
- Include setup/teardown if needed
- Add clear assertion messages

INCLUDE:
1. Test class/suite setup
2. Individual test methods
3. Fixtures/mocks
4. Parameterized tests where applicable
5. Comments explaining complex test logic

EXPECTED OUTPUT:
- Complete test file
- Coverage report interpretation
- Any test data files needed
```

---

### 9. Integration Test Generation

```
Create integration tests for {system_component}.

SYSTEM UNDER TEST:
{description_of_component}

INTEGRATION POINTS:
{list_all_external_systems_and_dependencies}

TEST SCENARIOS:
{describe_end_to_end_scenarios_to_test}

REQUIREMENTS:
- Testing framework: {framework}
- Test database: {real/mock/in-memory}
- External services: {mock/real/both}
- Authentication: {how_to_handle_auth}

INCLUDE:
1. Test environment setup
2. Data fixtures
3. Integration test cases
4. Cleanup/teardown
5. Docker compose file (if applicable)
6. CI/CD integration instructions

VERIFY:
- Correct data flow between components
- Error handling across boundaries
- Transaction integrity
- Performance under load
```

---

### 10. Test Data Generation

```
Generate realistic test data for {entity_type}.

SCHEMA:
{provide_data_model_or_schema}

REQUIREMENTS:
- Number of records: {count}
- Data format: {JSON/CSV/SQL/etc}
- Realistic values: {yes/no}
- Relationships: {maintain_referential_integrity}
- Edge cases: Include {list_edge_cases}

CONSTRAINTS:
- {field_name} must follow {pattern}
- Date ranges: {range}
- Value distributions: {normal/uniform/specific}

INCLUDE:
1. Valid test data (happy path)
2. Invalid test data (negative tests)
3. Edge case data
4. Load testing data (if count > 1000)
5. Script to load data into {database}
```

---

## Documentation

### 11. Function/Method Documentation

```
Generate comprehensive documentation for this function.

CODE:
{paste_function_code}

DOCUMENTATION STYLE: {Google/NumPy/Sphinx/JSDoc/etc}

INCLUDE:
1. **Summary**: One-line description
2. **Detailed Description**: 2-3 sentences explaining purpose, use cases, and important behavior
3. **Parameters**: Each parameter with type, description, default value, constraints
4. **Returns**: Return type and description
5. **Raises/Throws**: All possible exceptions with conditions
6. **Examples**: 2-3 usage examples showing different scenarios
7. **Notes**: Any important implementation details, gotchas, or performance considerations
8. **See Also**: Related functions/classes
9. **Since**: Version added (if applicable)
10. **Deprecated**: If applicable

CONTEXT:
- Target audience: {junior_devs/team/public_api}
- Complexity level: {simple/moderate/complex}
```

---

### 12. API Documentation Generation

```
Generate comprehensive API documentation for this endpoint.

ENDPOINT CODE:
{paste_endpoint_implementation}

FORMAT: OpenAPI 3.0 specification

INCLUDE:
1. **Endpoint**: Method and path
2. **Summary**: One-line description
3. **Description**: Detailed explanation
4. **Tags**: Categorization
5. **Parameters**:
   - Path parameters
   - Query parameters
   - Headers
   (Each with type, required, description, example, constraints)
6. **Request Body**:
   - Schema
   - Example
   - Content type
7. **Responses**:
   - Success (200, 201, etc.) with schema and example
   - Client errors (400, 401, 403, 404) with examples
   - Server errors (500, 503) with examples
8. **Security**: Authentication requirements
9. **Rate Limiting**: If applicable
10. **Examples**:
    - curl command
    - Python requests example
    - JavaScript fetch example
11. **Notes**: Important behavior, edge cases, deprecation warnings
```

---

### 13. README Generation

```
Generate a comprehensive README.md for this project.

PROJECT DETAILS:
- Name: {project_name}
- Type: {library/application/cli/etc}
- Language: {primary_language}
- Purpose: {what_problem_it_solves}

REPOSITORY: {github_url}

INCLUDE SECTIONS:
1. **Title & Badges**: Project name with status badges (build, coverage, version)
2. **Description**: 2-3 sentences explaining what it does
3. **Features**: Key features as bullet points
4. **Installation**:
   - Prerequisites
   - Step-by-step install instructions
   - Platform-specific notes
5. **Quick Start**: Minimal example to get started
6. **Usage**:
   - Basic usage examples
   - Common use cases
   - Configuration options
7. **API Reference**: Brief overview (link to full docs)
8. **Examples**: 3-5 complete examples
9. **Development**:
   - Setup development environment
   - Running tests
   - Contributing guidelines
10. **Architecture**: High-level architecture (with diagram if possible)
11. **Troubleshooting**: Common issues and solutions
12. **FAQ**: Frequently asked questions
13. **License**: License type
14. **Contributors**: Credits
15. **Changelog**: Link to CHANGELOG.md
16. **Support**: How to get help

TONE: {professional/friendly/technical}
AUDIENCE: {developers/end-users/both}
```

---

## Refactoring

### 14. Code Modernization

```
Refactor this {old_version} code to modern {new_version}.

CODE:
{paste_legacy_code}

MODERNIZATION GOALS:
- Use {modern_features} from {new_version}
- Improve readability
- Enhance type safety
- Better error handling
- Modern patterns and idioms

PRESERVE:
- Functionality (must pass existing tests)
- Public API (or document breaking changes)
- Performance characteristics

APPLY:
- {specific_modern_features}: e.g., async/await, type hints, pattern matching
- {design_patterns}: e.g., context managers, decorators
- {best_practices}: e.g., PEP 8, error handling

PROVIDE:
1. Refactored code with comments explaining changes
2. List of breaking changes (if any)
3. Migration guide
4. Updated tests
5. Performance comparison (if relevant)
```

---

### 15. Extract Function/Class Refactoring

```
Refactor this code by extracting reusable components.

CODE:
{paste_code_with_duplication_or_long_methods}

REFACTORING GOALS:
- Extract functions/methods that exceed {line_count} lines
- Eliminate code duplication
- Improve single responsibility principle
- Enhance testability

IDENTIFY:
1. Functions to extract with suggested names
2. Repeated code blocks
3. Responsibilities to separate
4. Parameters for extracted functions

PROVIDE:
1. Refactored code
2. Extracted utility functions/classes
3. Updated tests
4. Explanation of design decisions
```

---

## Architecture & Design

### 16. System Architecture Design

```
Design a system architecture for {application_description}.

REQUIREMENTS:
- Expected load: {users/requests_per_second}
- Data volume: {size_and_growth}
- Geographic distribution: {regions}
- Availability requirement: {uptime_percentage}
- Consistency requirements: {strong/eventual}

CONSTRAINTS:
- Budget: {budget_range}
- Technology preferences: {preferred_tech_stack}
- Team expertise: {team_skills}
- Timeline: {time_to_market}
- Compliance: {regulations_to_follow}

DESIGN:
1. **High-Level Architecture**:
   - System components
   - Data flow
   - Integration points
   - Mermaid diagram code

2. **Technology Stack**:
   - Frontend
   - Backend
   - Database(s)
   - Caching
   - Message queue
   - Infrastructure

3. **Data Architecture**:
   - Data models
   - Storage strategy
   - Backup strategy
   - Data retention

4. **Scalability Strategy**:
   - Horizontal vs vertical
   - Load balancing
   - Caching strategy
   - Database scaling

5. **Security Architecture**:
   - Authentication/Authorization
   - Data encryption
   - Network security
   - Secrets management

6. **Deployment Architecture**:
   - CI/CD pipeline
   - Infrastructure as Code
   - Monitoring & logging
   - Disaster recovery

7. **Tradeoffs**: Discuss key architectural decisions and alternatives
```

---

### 17. Database Schema Design

```
Design a database schema for {application_domain}.

REQUIREMENTS:
- Entities: {list_main_entities}
- Expected scale: {record_counts}
- Query patterns: {common_queries}
- Database type: {PostgreSQL/MySQL/MongoDB/etc}
- Normalization: {level_1NF_to_5NF}

RELATIONSHIPS:
{describe_key_relationships}

DESIGN:
1. **Tables/Collections**:
   - Table name
   - Columns with types and constraints
   - Primary keys
   - Foreign keys
   - Indexes

2. **Relationships**:
   - One-to-many
   - Many-to-many (with junction tables)
   - One-to-one

3. **Constraints**:
   - Unique constraints
   - Check constraints
   - Default values
   - Null constraints

4. **Indexes**:
   - Which columns to index
   - Composite indexes
   - Justification

5. **SQL Schema**:
   - CREATE TABLE statements
   - CREATE INDEX statements
   - Initial data (if needed)

6. **Migration Strategy**: How to version and migrate

7. **Performance Considerations**: Query optimization notes
```

---

## API Development

### 18. RESTful API Endpoint Design

```
Design a RESTful API endpoint for {functionality}.

RESOURCE: {resource_name}

REQUIREMENTS:
- HTTP Method: {GET/POST/PUT/PATCH/DELETE}
- Path: {suggested_path}
- Authentication: {required_auth_method}
- Rate limiting: {limits}

PROVIDE:
1. **Endpoint Specification**:
   - Complete path with parameters
   - HTTP method
   - Headers required

2. **Request**:
   - Query parameters (with validation rules)
   - Request body schema (JSON schema)
   - Example request

3. **Response**:
   - Success response schema
   - Example success response
   - Status codes

4. **Error Handling**:
   - Possible error codes
   - Error response format
   - Example error responses

5. **Implementation** ({framework}):
   - Complete endpoint code
   - Input validation
   - Business logic
   - Error handling
   - Response formatting

6. **Tests**:
   - Unit tests
   - Integration tests
   - Example test cases

7. **Documentation**:
   - OpenAPI/Swagger spec
   - curl examples
```

---

### 19. GraphQL Schema Design

```
Design a GraphQL schema for {domain}.

REQUIREMENTS:
- Entities: {list_entities}
- Queries needed: {list_read_operations}
- Mutations needed: {list_write_operations}
- Subscriptions: {real_time_requirements}

PROVIDE:
1. **Type Definitions**:
   - Object types
   - Input types
   - Enums
   - Scalars (custom if needed)

2. **Queries**:
   - List queries
   - Single item queries
   - Search/filter queries
   - Pagination strategy

3. **Mutations**:
   - Create operations
   - Update operations
   - Delete operations
   - Batch operations

4. **Subscriptions**: If applicable

5. **Resolvers**: Implementation for {language}

6. **Example Queries**: With variables

7. **Schema Documentation**: Descriptions for all fields
```

---

## Security Analysis

### 20. Security Threat Modeling

```
Perform threat modeling for {system/component}.

SYSTEM DESCRIPTION:
{describe_system_architecture_and_data_flow}

ASSETS TO PROTECT:
{list_sensitive_data_and_critical_functions}

METHODOLOGY: STRIDE (Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege)

ANALYZE:
1. **Data Flow Diagram**: Create or analyze existing

2. **Threat Identification**:
   For each component and data flow:
   - Spoofing threats
   - Tampering threats
   - Repudiation threats
   - Information disclosure threats
   - Denial of service threats
   - Elevation of privilege threats

3. **Risk Assessment**:
   For each threat:
   - Likelihood (High/Medium/Low)
   - Impact (Critical/High/Medium/Low)
   - Risk score
   - Attack scenario

4. **Mitigation Strategies**:
   For each significant threat:
   - Recommended controls
   - Implementation approach
   - Priority

5. **Security Requirements**: Derived from threats

6. **Test Plan**: How to verify mitigations
```

---

## Performance Optimization

### 21. Algorithm Optimization

```
Optimize this algorithm for better performance.

CURRENT IMPLEMENTATION:
{paste_code}

PERFORMANCE METRICS:
- Current time complexity: {big_O}
- Current space complexity: {big_O}
- Actual execution time: {time_with_input_size}
- Target performance: {target}

INPUT CHARACTERISTICS:
- Typical size: {size}
- Maximum size: {max_size}
- Data distribution: {random/sorted/skewed/etc}

OPTIMIZE:
1. **Analysis**:
   - Current complexity breakdown
   - Bottleneck identification
   - Improvement opportunities

2. **Optimization Strategies**:
   - Algorithm redesign
   - Data structure improvements
   - Caching opportunities
   - Parallelization potential

3. **Optimized Implementation**:
   - New code with comments
   - Time complexity: {new_big_O}
   - Space complexity: {new_big_O}

4. **Tradeoffs**:
   - Space vs time
   - Readability vs performance
   - Maintainability considerations

5. **Benchmarks**:
   - Performance comparison
   - Test cases with timing
   - Improvement percentage

6. **When to Use**: Conditions where optimization matters
```

---

## Bonus: Meta Prompts

### 22. Prompt Improvement Meta-Prompt

```
Improve this prompt for better AI responses.

CURRENT PROMPT:
{paste_prompt}

INTENDED USE CASE:
{describe_what_you_want_the_prompt_to_achieve}

ISSUES:
{what_problems_are_you_experiencing}

IMPROVE BY:
1. Adding necessary context
2. Making instructions clearer
3. Specifying output format
4. Adding examples
5. Including constraints
6. Defining success criteria

PROVIDE:
1. Improved prompt
2. Explanation of changes
3. Example output from improved prompt
4. Variations for different scenarios
```

---

## Usage Guidelines

### How to Use These Templates

1. **Copy the template** that matches your task
2. **Fill in all variables** (text in `{curly_braces}`)
3. **Customize** sections based on your specific needs
4. **Remove** sections that aren't relevant
5. **Add** project-specific context
6. **Test** with your LLM and iterate

### Best Practices

- Be specific: The more context you provide, the better the output
- Include examples: Show what good looks like
- Specify constraints: Define what you don't want
- Request explanations: Ask for reasoning, not just code
- Iterate: Refine based on initial output
- Validate: Always review and test AI-generated code

### Customization Tips

- Adjust technical depth based on your experience level
- Add company/project-specific coding standards
- Include relevant documentation links
- Specify preferred libraries/frameworks
- Define your quality criteria

---

## Template Categories Quick Reference

| Category | Template # | Use When |
|----------|-----------|----------|
| **Code Generation** | 1-3 | Creating new code from scratch |
| **Code Review** | 4-5 | Reviewing existing code for quality/security |
| **Debugging** | 6-7 | Fixing errors or performance issues |
| **Testing** | 8-10 | Creating tests or test data |
| **Documentation** | 11-13 | Writing docs, READMEs, API specs |
| **Refactoring** | 14-15 | Improving existing code structure |
| **Architecture** | 16-17 | Designing systems or databases |
| **API Development** | 18-19 | Creating REST or GraphQL APIs |
| **Security** | 20 | Analyzing security threats |
| **Optimization** | 21 | Improving performance |
| **Meta** | 22 | Improving your prompts |

---

## Advanced Techniques

### Chaining Prompts

For complex tasks, chain multiple templates:

1. Use Template #16 (Architecture Design)
2. Then Template #17 (Database Schema)
3. Then Template #18 (API Endpoints)
4. Then Template #11 (Documentation)

### Iterative Refinement

Start broad, then narrow:
1. First pass: Use basic template
2. Review output
3. Use Template #22 to improve your prompt
4. Rerun with improved prompt
5. Repeat until satisfied

### Context Building

Build rich context by including:
- Existing code patterns from your codebase
- Team coding standards
- Previous successful examples
- Specific constraints and requirements
- User stories or acceptance criteria

---

This library is a living document. Customize these templates for your team and contribute improvements back to the course community!
