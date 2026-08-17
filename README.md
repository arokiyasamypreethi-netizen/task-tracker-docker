# Task Tracker API

A simple REST API for managing tasks, built with Node.js and Express, backed by SQLite. Containerized with Docker using a multi-stage build.

## Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/tasks` | Create a new task |
| GET | `/tasks` | List all tasks |
| PUT | `/tasks/:id/done` | Mark a task as done |

## Running locally (without Docker)
npm install
node server.js


## Running with Docker

docker build -t task-tracker .
docker run -d -p 3000:3000 --name task-tracker-container task-tracker


## Example usage

curl -X POST http://localhost:3000/tasks -H "Content-Type: application/json" -d '{"title":"Learn Docker"}'
curl http://localhost:3000/tasks
curl -X PUT http://localhost:3000/tasks/1/done


## Multi-stage Docker build — image size comparison
| Build type | Image size |
|---|---|
| Single-stage | 214MB |
| Multi-stage | 206MB |

The multi-stage build separates dependency installation from the final runtime image, leaving build artifacts and caches out of the final image. For this small app the savings are modest (~4%), since there's no compiled build step — the gap grows significantly larger in projects with heavier build stages (e.g. TypeScript or frontend bundling).

## Issues I hit while building this
- Initial container ran fine but returned an empty task list on first test — turned out to be expected behavior, since the containerized database starts fresh and separate from any locally-run instance of the app.
- Amazon Linux uses `dnf`, not `apt` — had to install Node.js with `sudo dnf install nodejs npm -y` instead of the Debian/Ubuntu approach.
- Git commits initially showed the EC2 instance's auto-generated default identity instead of my own — fixed by setting `git config --global user.name/user.email` and rewriting existing commit authorship with `git rebase -r --root --exec "git commit --amend --no-edit --reset-author"`.

## Tech used
Node.js, Express, SQLite, Docker (multi-stage build), Git/GitHub, deployed on AWS EC2
