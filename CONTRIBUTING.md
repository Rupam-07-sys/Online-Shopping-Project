# Contributing

Thank you for considering a contribution to Online Shopping Platform.

## Ways to contribute

- Report reproducible bugs.
- Suggest improvements or new features.
- Improve setup instructions and technical documentation.
- Submit focused fixes with appropriate tests.

## Before making changes

1. Check existing issues and pull requests to avoid duplicate work.
2. Create a branch from `main`.
3. Keep changes focused and explain the reason for them.
4. Do not commit passwords, API keys, database dumps containing personal data, or other secrets.

## Development workflow

```bash
git checkout main
git pull origin main
git checkout -b feature/short-description
# make and test your changes
git add .
git commit -m "feat: describe the change"
git push -u origin feature/short-description
```

Open a pull request against `main` and include:

- What changed and why.
- How the change was tested.
- Screenshots for user-interface changes, when applicable.
- Any database or configuration changes required.

## Code and security expectations

- Use `PreparedStatement` for database queries.
- Validate request data on the server.
- Do not expose credentials or personal information.
- Keep JSP files focused on presentation as the application is refactored.
- Update the relevant documentation when behavior, setup, or schema changes.

## Reporting vulnerabilities

Please do not publish exploitable security details in a public issue. Contact the repository owner privately through GitHub to coordinate a responsible report.
