# nginx-log-analyzer

A bash script for analyzing nginx access logs. Shows top statistics by IP, path, status code, and user agent.

> Project idea and requirements taken from [roadmap.sh](https://roadmap.sh/projects/nginx-log-analyser).

## Requirements

- bash
- awk
- sort, uniq (standard unix utilities)

## Usage

```bash
./nginx_log_analyzer.sh [options] <log_file>
```

### Options

| Flag | Description |
|------|-------------|
| `-h`, `--help` | Show help message |

### Examples

```bash
./nginx_log_analyzer.sh /var/log/nginx/access.log
./nginx_log_analyzer.sh ./my.log
```

## Output

```
Top 5 IP addresses with the most requests:
192.168.1.1 - 142 requests
10.0.0.5 - 98 requests
...

Top 5 most requested paths:
/index.html - 312 requests
/api/users - 201 requests
...

Top 5 response status codes:
200 - 891 requests
404 - 73 requests
...

Top 5 user agents:
Mozilla/5.0 ... - 534 requests
curl/7.68.0 - 12 requests
...
```

## Log format

The script expects the standard nginx combined log format:

```
$remote_addr - $remote_user [$time_local] "$request" $status $body_bytes_sent "$http_referer" "$http_user_agent"
```
