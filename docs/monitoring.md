## Monitoring Execution

The monitoring script checks disk usage, memory usage, CPU usage, and application health. It records timestamped results and reports warnings when problems are detected.# Monitoring and Troubleshooting

The monitoring script checks:

- Disk usage
- Memory usage
- CPU usage
- Application health endpoint

Monitoring results are stored in logs/monitor.log.

The application failure test was performed by stopping
the systemd service.

The monitoring script detected the failure and reported
that the application was down.

The application was restarted and health was verified
using the /health endpoint.
