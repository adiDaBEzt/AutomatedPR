# Contributing to AutomatedPR

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## Getting Started

1. Fork the repository
2. Clone your fork locally
3. Create a new branch for your feature or bugfix
4. Make your changes
5. Test your changes
6. Submit a pull request

## Development Setup

### Prerequisites
- Node.js 18 or higher
- Git
- GitHub CLI (optional but recommended)

### Installation
```bash
git clone https://github.com/YOUR_USERNAME/AutomatedPR.git
cd AutomatedPR
npm install
```

### Running the Demo App
```bash
cd demo-app
open index.html
```

## Pull Request Process

1. **Create a branch** with a descriptive name:
   - `feature/add-new-feature`
   - `bugfix/fix-issue-123`
   - `docs/update-readme`

2. **Make your changes** following our coding standards

3. **Test your changes** thoroughly

4. **Commit your changes** with clear, descriptive messages:
   ```bash
   git commit -m "Add user authentication feature"
   ```

5. **Push to your fork**:
   ```bash
   git push origin feature/add-new-feature
   ```

6. **Create a Pull Request** on GitHub

## Code Review

All pull requests will be automatically reviewed by Bob Shell, our AI code reviewer. Bob will:
- Check for code quality issues
- Identify potential bugs
- Suggest improvements
- Verify coding standards

Please address any feedback from Bob before requesting a human review.

## Coding Standards

- Use meaningful variable and function names
- Add comments for complex logic
- Follow existing code style
- Keep functions small and focused
- Write self-documenting code

## Issue Triage

When you create an issue, Bob Shell will automatically:
- Categorize it (bug, feature, documentation, etc.)
- Assign priority (high, medium, low)
- Apply relevant labels
- Provide initial guidance

## Questions?

If you have questions, feel free to:
- Open an issue with the `question` label
- Check existing issues for similar questions
- Review the documentation in the `.github/workflows/README.md`

## License

By contributing, you agree that your contributions will be licensed under the same license as the project.

Thank you for contributing! 🎉