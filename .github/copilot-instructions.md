# Testing rules for this project

- Never change files in practice_api/. That is the app under test.
- Use the fixtures in tests/conftest.py and base_url. Don't hardcode the URL.
- When testing filters, test each filter on its own AND combined.
- Make test data unique with uuid.uuid4().
- Use only Python features available in Python 3.12, the version CI runs.
- Run the whole test suite before saying you're done, not just one file.