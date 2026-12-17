# Jekyll with Caddy

Jekyll 4.4.1 turns the Markdown under `content/` into HTML during the Docker build. Only `_site/` and the Caddy configuration are copied into the serving image. Edit `content/harbor.md` to change the nested route.

## Run locally

With Docker available, run these commands in the repository root.

```sh
docker build -t jekyll-example .
docker run --rm -p 127.0.0.1:8080:8080 -e PORT=8080 jekyll-example
```

## Check the result

From a second shell, set `BASE=http://127.0.0.1:8080` or use the HTTPS address of your deployed app without a trailing slash.

```sh
curl -fsS "$BASE/" | grep -F 'A walk by the water'
curl -sS -D - -o /dev/null "$BASE/routes/harbor"
curl -fsS "$BASE/routes/harbor/" | grep -F 'ferry stop'
curl -fsS "$BASE/assets/site.css" | grep -F ':root'
curl -sS -w '\n%{http_code}\n' "$BASE/no-such-page"
```

Expect a 308 to `/routes/harbor/` and a 404 with “Trail not found” for the missing page. The dedicated check path is `/ready.txt`. Setting it to `/` can replace the homepage with the platform health response.

## Deploy

[Deploy this sample on Gregale](https://gregale.dev/deploy?repo=https://github.com/gregale-dev/jekyll-starter) or use the [Gregale CLI](https://gregale.dev/docs/cli) in this directory. Pick an unused name and check the plan before confirming. Only use public access for this disposable, read-only sample. Hosting uses your account allowance.

```sh
gregale deploy --name YOUR_UNIQUE_SLUG --source=worktree --dry-run
gregale deploy --name YOUR_UNIQUE_SLUG --source=worktree --no-require-authn
```

After testing, remove only the app you created with `gregale apps rm YOUR_UNIQUE_SLUG`. No database or credentials are required by the sample.
