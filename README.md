<h1 align="center">
  <a style="display: inline-block;" href="https://enterwell.net/" target="_blank">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://enterwell.net/wp-content/uploads/2023/05/ew-logomark-color-negative-128.x71089.svg">
      <img width="128" height="128" alt="logo" src="https://enterwell.net/wp-content/uploads/2023/05/ew-logomark-color-positive-128.x71089.svg">
    </picture>
  </a>
  <p>Enterwell WP starter</p>
</h1>
<p align="center">Start a new project with <b>backend</b> (PHP), <b>frontend</b> (jQuery, React, Sass, Webpack) and<br> <b>Wordpress CMS</b> to orchestrate them all.</p>
<div align="center">
  <a style="display: inline-block;" href="https://www.php.net/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-plain.svg" alt="php" width="30" />
  </a>
  <a style="display: inline-block;" href="https://wordpress.org/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/wordpress/wordpress-original.svg" alt="wordpress" width="30" />
  </a>
  <a style="display: inline-block;" href="https://jquery.com/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/jquery/jquery-plain-wordmark.svg" alt="jquery" width="30" />
  </a>
  <a style="display: inline-block;" href="https://reactjs.org/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/react/react-original-wordmark.svg" alt="react" width="30" />
  </a>
  <a style="display: inline-block;" href="https://sass-lang.com/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/sass/sass-original.svg" alt="sass" width="30" />
  </a>
  <a style="display: inline-block;" href="https://symfony.com/doc/current/frontend.html" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/webpack/webpack-original.svg" alt="webpack" width="30" />
  </a>
  <a style="display: inline-block;" href="https://www.mysql.com/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mysql/mysql-original-wordmark.svg" alt="mysql" width="30" />
  </a>
  <a style="display: inline-block;" href="https://getcomposer.org/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/composer/composer-original.svg" alt="composer" width="30" />
  </a>
  <a style="display: inline-block;" href="https://yarnpkg.com/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/yarn/yarn-original-wordmark.svg" alt="yarn" width="30" />
  </a>
  <a style="display: inline-block;" href="https://www.docker.com/" target="_blank">
    <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@latest/icons/docker/docker-original.svg" alt="docker" width="30" />
  </a>
</div>

<div align="center">

[![Build and test](https://github.com/Enterwell/wp-starter/actions/workflows/github-actions-build-qa.yml/badge.svg)](https://github.com/Enterwell/wp-starter/actions/workflows/github-actions-build-qa.yml)
![GitHub last commit](https://img.shields.io/github/last-commit/Enterwell/wp-starter?label=Last%20commit)
[![GitHub issues](https://img.shields.io/github/issues/Enterwell/wp-starter?color=0088ff)](https://github.com/Enterwell/wp-starter/issues)
[![GitHub contributors](https://img.shields.io/github/contributors/Enterwell/wp-starter)](https://github.com/Enterwell/wp-starter/graphs/contributors)
[![GitHub pull requests](https://img.shields.io/github/issues-pr/Enterwell/wp-starter?color=0088ff)](https://github.com/Enterwell/wp-starter/pulls)

</div>

## 📦 What's inside

| | Version | Where to change it |
|---|---|---|
| WordPress | 7.2 | `EW_WP_VERSION` in the `Dockerfile` |
| PHP | 8.4 | `FROM php:...` in the `Dockerfile` |
| Node / Composer | 26 / 2.11 | `COPY --from=...` in the `Dockerfile` |
| Better WP Security, FluentSMTP, W3 Total Cache, Yoast SEO | pinned | plugin list in the `Dockerfile` |

WordPress core is **not** in this repository, it is downloaded while the image is built. The repository holds only your code:

```
.devcontainer/   dev container example
.infra/          nginx, PHP, supervisor, Redis and wp-config.php, local certificate
.init/           one-time script that renames the template to your project
plugins/         your plugin
themes/          your theme
uploads/         local uploads (not committed)
Dockerfile       development, staging and production images
```

## 🚀 Start a new project

You need Docker, Bash and OpenSSL. On Windows, work inside WSL.

**1. Copy the template** into your own repository, without its `.git` folder, so you don't push to the template by accident.

**2. Name your project.** Edit `.init/config.conf`, then run:

```bash
bash .init/init.sh
```

The script renames the plugin, theme, namespace, API route and domain, generates new WordPress keys and salts, and then deletes `.init`. Run it once, before anything else, and commit the result.

**3. Prepare your machine** (once per machine):

```bash
docker network create local
docker run -d --name database --network local -p 127.0.0.1:3306:3306 -v mariadb-data:/var/lib/mysql -e MARIADB_ALLOW_EMPTY_ROOT_PASSWORD=1 mariadb:11
```

To get HTTPS without browser warnings, install the Enterwell root certificate ([instructions](https://enterwellhq.notion.site/README-2494d990896c80aeb160d7f23bd47cb7)). The local certificate covers only `*.ew.local` domains.

**4. Add your domain** to the hosts file (`/etc/hosts`, on Windows `C:\Windows\System32\drivers\etc\hosts`):

```
127.0.0.1 <project>.ew.local
```

**5. Start the dev container.** Copy `.devcontainer/devcontainer.json.example` to `.devcontainer/devcontainer.json`, set your own container name and `WP_DB_NAME`, and open the folder in the container with VS Code or PhpStorm.

**6. Create the database** (in the container terminal):

```bash
wp db create --allow-root
```

**7. Finish in the browser.** The domain is the `webAppServerDomain` you set in `.init/config.conf`:

| | URL |
|---|---|
| Site | `https://<project>.ew.local` |
| Admin | `https://<project>.ew.local/wp-admin` |

Open the site, go through the WordPress installation, then:

- activate your theme and plugin
- set **Settings → Permalinks** to **Post name**. With plain permalinks, `/wp-json/...` returns a web page instead of the API and the theme's API calls fail.

## 🧑‍💻 Daily work

Run these in the container:

| Task | Folder | Command |
|---|---|---|
| Add a Gutenberg block / component / format | theme | `yarn add-block` / `yarn add-component` / `yarn add-format` |
| Install packages after a lock file changes | plugin, theme | `composer install` |
| Install packages after a lock file changes | theme | `yarn install` |
| Prepare plugin tests (once) | plugin | `bash bin/install-wp-tests.sh <test-db> root "" database $EW_WP_VERSION` |
| Run plugin tests | plugin | `XDEBUG_MODE=off vendor/bin/phpunit` |

- Webpack starts with the container and serves assets on port `10001`. The port is set in `theme-config.json`, in the `start` script in `package.json` and in `devcontainer.json`.
- `vendor` and `node_modules` are copied into your folders only if they are missing. After pulling a changed lock file, install the packages yourself.
- Use a separate database for tests. The tests delete its content.
- Only one project at a time can use ports `443` and `10001`.

## 🚢 Staging and production images

```bash
docker build --target production -t <image> .
```

Use `--target staging` for staging. The two images have the same content and differ only in `WP_ENVIRONMENT_TYPE`.

| Setting | Value |
|---|---|
| Required variables | `WP_DB_NAME`, `WP_DB_USER`, `WP_DB_PASSWORD`, `WP_DB_HOST` |
| HTTP port | `80`. HTTPS must end at a proxy that sends `X-Forwarded-Proto: https` |
| Uploads | `/home/uploads`. Mount persistent storage on `/home`, otherwise uploads are lost on every deploy |
| PHP errors | Never shown to visitors, written to the container log |
| SSH | `2222`, for the Azure Portal only |

**Development only, never in these images:** Xdebug, Composer, Node, tests and test packages, `node_modules`, theme sources and webpack config, and the local domain and certificate. If you add development files to the plugin or theme, also add them to the cleanup step in the `production-setup` stage of the `Dockerfile`.

`azure-pipelines.yml` builds and pushes the image from the `stage` and `main` branches. It needs the variables `containerRegistryServer`, `containerRegistryUsername`, `containerRegistryPassword`, `imageName` and `target` (`staging` or `production`).

## ⚠️ Important notes

- **Add WordPress plugins in the `Dockerfile`, not in the admin.** In development they disappear when the container is recreated, and on staging and production installing from the admin is disabled.
- **Update WordPress and plugins in the `Dockerfile` too.** Automatic updates are off, so security updates are your responsibility.
- **The bundled plugins are installed, but not activated.** Better WP Security and W3 Total Cache write to `wp-config.php` and `wp-content` inside the container, and those changes are lost on every deploy. Add the ones you need to the repository.
- **Activate plugins in the admin, or with `runuser -u www-data -- wp plugin activate <plugin>`.** With `--allow-root`, Better WP Security makes `wp-config.php` readable only by root and the site stops working.
- **Better WP Security isn't ready for PHP 8.4 and newer.** Its deprecations and notices are hidden only in development, in `wp-config.php` and with an OPcache exclusion in the `Dockerfile`. Remove both when the plugin is fixed.
- **Never deploy with the template's keys and salts.** They are public. If you skipped `init.sh`, replace them in `.infra/config/wp-config.php`.
- **Never expose port `2222` to the internet.** The SSH password is the public one that Azure App Service requires.
- **Two React versions.** Code in `assets/gutenberg` uses the React that ships with WordPress (18), the rest of the theme uses its own (19). Don't use React 19 features in blocks.
- **Blocks use block API version 3.** The root element of every block editor component needs `useBlockProps()`. Inner block templates go in the block's `manifest.json`.
- **Keep PHPUnit on 9 and Sass on 1.** The WordPress test suite and Webpack Encore don't support newer versions yet.
- **`resolutions` in the theme's `package.json`** replace vulnerable packages used by the build tools. Remove them when Webpack Encore updates its own.
- **Don't commit secrets.** Pass them as environment variables. `.env` files are ignored by Git and Docker.
- **The example API endpoint is public.** `POST /wp-json/<route>/v1/user-applications` accepts anonymous requests. Remove it, or change its `permission_callback`, if you don't need it.

## 📖 Documentation

More details are in the [documentation on Notion](https://enterwellhq.notion.site/README-2494d990896c80aeb160d7f23bd47cb7).

## 🪪 License

The MIT License (MIT). Please see [LICENSE](./LICENSE) for more information.
