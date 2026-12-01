# CI/CD and Docker for Modern 

[![API tests](https://github.com/anuradha-learn/cicd-docker-for-qa-solutions/actions/workflows/api-tests.yml/badge.svg)](https://github.com/anuradha-learn/cicd-docker-for-qa-solutions/actions/workflows/api-tests.yml)

Starter project for the free course **CI/CD and Docker for Modern QA: API and AI Test Suites with GitHub Actions and Copilot**, by Anuradha Agarwal.

You start with a finished pytest suite and make it run on its own: on every push in GitHub Actions, inside Docker containers, as a nightly AI regression run, as a required check before merging, and as a test report published on the web.

The app under test is **NexaDesk Lite**, the IT and HR service desk for the employees of a company called Nexa Group. It runs on your own computer and has:

- **Tickets**: an API with business rules written down in [REQUIREMENTS.md](REQUIREMENTS.md)
- **An AI assistant**: it answers employee questions in different words every time, so the tests check facts, not exact wording

- Course playlist on YouTube: [CI/CD and Docker for QA](YOUTUBE_PLAYLIST_LINK)
- Blog: [anuradhaagarwal.com](https://anuradhaagarwal.com)
- YouTube: [@Anuradha-Agarwal](https://www.youtube.com/@Anuradha-Agarwal)

### New to pytest?

This course continues **pytest API Testing for AI Apps**, where you write the tests in this repo yourself. If you missed it, watch the [pytest playlist](PYTEST_PLAYLIST_LINK) or use its starter repo, [pytest-for-testers](https://github.com/anuradha-learn/pytest-for-testers), first. This course assumes you can read and run those tests.

---

## What you need

- **Python 3.10 or newer**. Download it from [python.org](https://www.python.org/downloads/).
  - Windows: on the first installer screen, tick **Add python.exe to PATH**.
- **Git** and a free **GitHub account**. GitHub Actions runs in your own GitHub repository, so a ZIP download is not enough for this course.
- **Docker Desktop**, from Part 2. Download it from [docker.com](https://www.docker.com/products/docker-desktop/).
- **A code editor**. The lessons use VS Code, but any editor works.
- **GitHub Copilot** (optional). The Free plan is enough for Lesson 1.7. Lesson 5.4 is a watch-only demo.

No API keys and no paid tools are needed. The "AI" in this project is a small fake assistant that runs locally.

---

## Step 1: Create your own copy of this repository

Use the template, not Fork. Your copy then has GitHub Actions switched on and can run scheduled workflows, which Part 4 needs.

1. At the top of this page, click **Use this template**, then **Create a new repository**.
2. Choose your account, name it `cicd-docker-for-qa`, and keep it **Public**. Public repositories get GitHub Pages for free, which Lesson 5.3 uses.
3. Click **Create repository**.
4. Clone **your** copy:

```bash
git clone https://github.com/<your-username>/cicd-docker-for-qa.git
cd cicd-docker-for-qa
```

> All commands below are run from the **project folder** (the one that contains `README.md`).

---

## Step 2: Create and activate a virtual environment

A virtual environment keeps this project's packages separate from the rest of your computer.

**Windows (PowerShell)**

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

If PowerShell says running scripts is disabled, run this once, then activate again:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

**Windows (Command Prompt)**

```bat
python -m venv .venv
.venv\Scripts\activate.bat
```

**macOS (Terminal)**

```bash
python3 -m venv .venv
source .venv/bin/activate
```

When it works, your prompt starts with `(.venv)`. From now on, `python` works on both Windows and macOS.

> Every new terminal window needs the environment activated again.

---

## Step 3: Install the packages

```bash
python -m pip install -r requirements.txt
```

This installs pytest, requests, FastAPI and uvicorn. The course adds a few more packages as you go.

---

## Step 4: Start NexaDesk Lite

The tests talk to NexaDesk Lite, so it must be running whenever you run them on your computer.

In your terminal (with the virtual environment active), run:

```bash
uvicorn practice_api.stub_api:app --reload
```

Leave this terminal running. Then open these in your browser:

- NexaDesk web page: <http://127.0.0.1:8000/app>
- API docs: <http://127.0.0.1:8000/docs>
- All tickets: <http://127.0.0.1:8000/tickets>

Stop the API with **Ctrl + C** in that terminal.

### What NexaDesk Lite offers

| Method | Path | What it does |
|---|---|---|
| GET | `/` | Check that NexaDesk Lite is running |
| GET | `/app` | The NexaDesk web page, which calls this same API |
| GET | `/tickets` | List tickets. Optional filters: `?category=IT` or `HR`, `?priority=P1`, `P2` or `P3` |
| GET | `/tickets/{id}` | One ticket. Returns 404 if it does not exist |
| POST | `/tickets` | Create a ticket. Returns 201, or 422 if the data breaks a rule |
| DELETE | `/tickets/{id}` | Delete a ticket. Returns 204, or 404 if it does not exist |
| POST | `/reset` | Put the starting tickets back |
| POST | `/assistant/ask` | Ask the AI assistant a question. Same facts, different wording each time |

---

## Step 5: Check your starting point

Open a **second terminal** in the project folder, activate the virtual environment again (Step 2), then run:

```bash
pytest
```

Expected result:

```text
29 passed, 1 skipped, 1 xfailed
```

- The **skipped** test is a placeholder for a feature that does not exist yet.
- The **xfailed** test is a known bug: a title of exactly 100 characters is rejected. It is marked as an expected failure so the suite stays green.

This green run is your starting point. In Lesson 1.1 you begin making it run automatically.

---

## Project structure

```
cicd-docker-for-qa/
  practice_api/
    stub_api.py          NexaDesk Lite, the app you test
    nexadesk.html        the NexaDesk web page
  tests/
    conftest.py          shared fixtures: base_url and the data reset
    test_tickets.py      ticket API tests
    test_ticket_changes.py  create and delete tests
    test_assistant.py    AI assistant tests
    data/
      assistant_questions.json  questions and facts for the assistant tests
  REQUIREMENTS.md        the rules the tests check
  pytest.ini             pytest settings and markers (api, ai)
  requirements.txt       packages to install
  README.md              this file
```

You add these during the course:

```
  .github/workflows/     GitHub Actions workflows (Parts 1, 3, 4 and 5)
  docker/                Dockerfiles for the tests and the API (Parts 2 and 3)
  compose.yaml           runs the API and the tests together (Part 3)
  scripts/               the test summary script (Part 5)
```

---

## Lesson code: tags and the solutions branch

This repository has three things that help you follow along:

- **`main`**: the starting point you copied, also tagged `part-0-start`.
- **`solutions` branch**: the finished course, one commit per lesson.
- **Tags**: one per lesson that changes code (`lesson-1.2`, `lesson-1.3`, and so on), plus one at the end of each part (`part-1-end` to `part-5-end`).

Each lesson's resources link to two tags: the code at the start of the lesson and the code at the end.

**Browse or download a lesson's code on GitHub**

- Browse: `https://github.com/anuradha-learn/cicd-docker-for-qa/tree/lesson-1.4`
- Download a ZIP: `https://github.com/anuradha-learn/cicd-docker-for-qa/archive/refs/tags/lesson-1.4.zip`

**Compare or catch up from your own copy**

Your copy does not include these tags, because the template copies only `main`. Add this repository as a second remote once:

```bash
git remote add course https://github.com/anuradha-learn/cicd-docker-for-qa.git
git fetch course --tags
```

Then:

```bash
git diff lesson-1.3 lesson-1.4                         # see what changed in Lesson 1.4
git checkout lesson-1.4 -- .github/ requirements.txt  # copy those files into your project
```

Try each lesson yourself first. Use the solutions to compare, not to copy.

---

## Troubleshooting

**`python` is not recognized (Windows)**
Reinstall Python and tick **Add python.exe to PATH**, or use `py` instead of `python`, for example `py -m venv .venv`.

**`python: command not found` (macOS)**
Use `python3` to create the environment. After activating it, `python` works.

**`ModuleNotFoundError: No module named 'practice_api'`**
You are not in the project folder. Use `cd` to move into the folder that contains `README.md`, then run the command again.

**`No module named pytest` or `No module named uvicorn`**
The virtual environment is not active in this terminal. Activate it (Step 2).

**`ConnectionError` or `Connection refused` in API tests on your computer**
NexaDesk Lite is not running. Start it in another terminal (Step 4).

**`Connection refused` when the tests run inside Docker**
Inside a container, `localhost` means the container itself, not your computer. Lesson 2.4 explains this and shows the fix.

**`address already in use` when starting the API or Docker Compose**
Another copy of the API is already using port 8000. Stop it with Ctrl + C in its terminal, or run `docker compose down`, then try again.

**`Cannot connect to the Docker daemon`**
Docker Desktop is not running. Start it and wait until it says it is running.

**The Actions tab shows no runs**
Check that the workflow file is inside `.github/workflows/` and ends in `.yml`. If you forked this repository instead of using the template, open the Actions tab and click the button to enable workflows.

**API tests pass alone but fail together, or fail when run in parallel**
The tests share the API's data, and the `reset_data` fixture resets it before each test. Lesson 1.6 explains why this breaks parallel runs.

---

## Getting help

If something in this project does not work, open an issue on the GitHub repository with:

- your operating system and Python version (`python --version`)
- the command you ran
- the full error message


only the AI tests are safe to run in parallel, and why the ticket tests aren't. The next person who tries minus n 4 won't lose an afternoon finding out."