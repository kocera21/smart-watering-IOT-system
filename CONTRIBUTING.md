# Contributing to Smart Watering System

Thank you for your interest in contributing! This document provides guidelines and instructions for contributing to the project.

## Code of Conduct

- Be respectful and constructive
- Provide helpful feedback
- Focus on the code, not the person
- Help maintain a welcoming environment

## How to Contribute

### 1. Report Issues
- Describe the problem clearly
- Include MATLAB version and toolbox versions
- Provide steps to reproduce
- Attach error messages and screenshots if applicable

### 2. Suggest Improvements
- Describe the enhancement
- Explain the use case
- Provide examples if possible

### 3. Submit Code Changes

#### Prerequisites
- Fork the repository
- Create a new branch: `git checkout -b feature/your-feature-name`

#### Guidelines
- Follow MATLAB naming conventions
- Add comments to complex code
- Test thoroughly before submitting
- Keep commits focused and descriptive

#### Commit Messages
```
[Type] Brief description

Detailed explanation of changes if needed.

Type options: [Feature], [Fix], [Docs], [Refactor], [Test]
```

#### Testing
- Run full analysis with test dataset
- Verify decision boundary plots display correctly
- Check confusion matrix calculations
- Validate ThingSpeak integration if modified

### 4. Submit Pull Request
- Link related issues
- Describe changes clearly
- Ensure all tests pass
- Follow the template provided

## Development Setup

```bash
git clone <your-fork-url>
cd smart-watering-system
git checkout -b feature/feature-name
```

## Code Style

### MATLAB Conventions
```matlab
% Use clear variable names
% Add function headers with description
% Comment complex logic
% Use section breaks (%%)

%% Section Name
% Description of what this section does

function output = myFunction(input1, input2)
    % MYFUNCTION Brief description
    % output = MYFUNCTION(input1, input2)
    %
    % Detailed explanation
    
    output = input1 + input2;
end
```

## Areas for Contribution

### Easy
- [ ] Improve documentation
- [ ] Add more comments to code
- [ ] Fix typos

### Medium
- [ ] Add new ML algorithms
- [ ] Improve visualization
- [ ] Add data validation

### Advanced
- [ ] Mobile app integration
- [ ] Real hardware implementation
- [ ] Deep learning models
- [ ] Multi-language support

## Questions?

- Check existing issues and discussions
- Review project documentation
- Contact maintainers

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for making this project better!
