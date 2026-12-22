# Jenkins with Chrome for Selenium

A Dockerfile that adds Google Chrome, Python 3, Selenium, pytest and xvfb to the official Jenkins image, so Jenkins jobs can run Selenium tests in the container.

## Build

```sh
docker build --platform linux/amd64 -t customjenkins:v1 .
```

Chrome is only published for amd64, so the `--platform` flag is needed on ARM machines such as Apple silicon.

## Run

```sh
docker run --rm --platform linux/amd64 -p 8080:8080 -p 50000:50000 -v "pathToLocation":/var/jenkins_home customjenkins:v1
```

Replace `pathToLocation` with a folder on your machine for the Jenkins data, then open http://localhost:8080.

In a job, run Chrome with `--headless` or start the tests through `xvfb-run`.
