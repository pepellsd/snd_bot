set windows-powershell := true

# run linter
lint:
    ruff check --config pyproject.toml --fix

# run mypy
mypy:
    mypy . --config pyproject.toml --exclude local_test --explicit-package-bases

# run all tests
test:
    pytest --verbose --exitfirst --failed-first  --showlocals

# run commitezen commit
c:
    cz commit

# run commitezen bump version
new-ver:
    cz bump
    uv sync
    git add uv.lock
    git commit --amend --no-edit
    git tag -f v$(cz version --project)
