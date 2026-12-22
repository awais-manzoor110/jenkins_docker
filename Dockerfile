FROM jenkins/jenkins:latest

USER root

# Google Chrome is only published for amd64, so build with --platform linux/amd64 on ARM machines.
# Selenium Manager downloads the matching chromedriver when a test starts.
RUN apt-get update \
    && apt-get install -y wget python3 python3-pip xvfb \
    && wget -q -O /tmp/chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    && apt-get install -y /tmp/chrome.deb \
    && rm -rf /tmp/chrome.deb /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --break-system-packages -r requirements.txt

# Display used by xvfb
ENV DISPLAY=:99

USER jenkins
