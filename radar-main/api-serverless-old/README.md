# Serverless API Remnants (DEPRECATED)

This folder contains legacy code from when Vercel PHP Serverless Runtime was intended.

**DO NOT use this for deployment.** The project now uses Docker Container mode:
- `vercel.json` → `"framework": "container"`
- `Dockerfile` handles the PHP/nginx runtime
- Root `index.php` handles all requests

The files in this directory are kept for reference only:
- `api/index.php` — old serverless entry point
- `api/php.ini` — old PHP extensions config
- `api/admin.php`, `api/writer.php` — old serverless wrappers

When Vercel builds the container image, it uses the Dockerfile which:
- Installs `pdo_pgsql` and `pgsql` extensions (available)
- Uses PHP 8.2-fpm-alpine (correct version)
- Starts nginx + php-fpm via `start.sh`