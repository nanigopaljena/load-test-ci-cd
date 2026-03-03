# JMeter CI Pipeline

Run scheduled JMeter POST tests against jsonplaceholder (demo). Conservative defaults used.

How to run locally:
1. Install JMeter and ensure `jmeter` command is on PATH.
2. `chmod +x scripts/run-load-test.sh`
3. `./scripts/run-load-test.sh`

CI: GitHub Actions is preconfigured at `.github/workflows/jmeter-load-test.yml`.

IMPORTANT: Do not run heavy load against public demo APIs. Use your own staging endpoints for large tests.