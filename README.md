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
| Terraform | 1.17.3 | `terraformVersion` in `azure-pipelines.yml` |

WordPress core is **not** in this repository, it is downloaded while the image is built. The repository holds only your code:

```
.devcontainer/   dev container example
.infra/          nginx, PHP, supervisor, Redis and wp-config.php, local certificate
.infra/terraform Azure resources for staging and production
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

The script renames the plugin, theme, namespace, API route, domain and Azure project, generates new WordPress keys and salts, and then deletes `.init`. Run it once, before anything else, and commit the result.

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
| Optional variables | `WP_DB_SSL=true` encrypts the database connection, `EW_SITE_DOMAIN` sets the site's domain |
| HTTP port | `80`. HTTPS must end at a proxy that sends `X-Forwarded-Proto: https` |
| Uploads | `/home/uploads`. Mount persistent storage on `/home`, otherwise uploads are lost on every deploy |
| PHP errors | Never shown to visitors, written to the container log |
| SSH | `2222`, for the Azure Portal only |

**Development only, never in these images:** Xdebug, Composer, Node, tests and test packages, `node_modules`, theme sources and webpack config, and the local domain and certificate. If you add development files to the plugin or theme, also add them to the cleanup step in the `production-setup` stage of the `Dockerfile`.

## ☁️ Deploy to Azure

The pipeline in `azure-pipelines.yml` runs in Azure DevOps. It builds the image, creates everything the site needs on Azure with Terraform, and deploys the site.

| Branch | Environment | Address | Settings |
|---|---|---|---|
| `main` | production | `https://<name>.azurewebsites.net` | `.infra/terraform/production.tfvars` |
| `stage`, or any branch you start by hand | staging | `https://<name>-staging.azurewebsites.net` | `.infra/terraform/staging.tfvars` |

`<name>` is the `azureProjectName` you set in `.init/config.conf`. The script saves it as `projectName` in `azure-pipelines.yml`. It must be unique in all of Azure.

Each environment gets its own Web App, MySQL 8.4 server and, if you want, a domain with a free HTTPS certificate. **You pay for each environment separately.** If you don't need staging, don't create the `stage` branch.

### Set it up

You do this once per project. Steps 1–4 need an Azure admin, steps 5–7 an Azure DevOps project admin.

**1. Shared resources.** You need a container registry, and a storage account for the Terraform state. All projects can share them, so your company may already have both. The registry must be in the same subscription as the site. In that subscription, also register the resource providers `Microsoft.Web` and `Microsoft.DBforMySQL` (**Subscriptions → Resource providers**).

**2. Project resources.** Create an empty resource group, and a private blob container in the storage account from step 1. Don't share the container with other projects, because the state in it contains the database password.

**3. Identity for the pipeline.** In **Microsoft Entra ID → App registrations**, create a registration with the default settings. The pipeline logs in to Azure as this app.

**4. Roles.** Give them to the app from step 3, under **Access control (IAM)** of each resource:

| Role | On | Why |
|---|---|---|
| Contributor | the resource group | create the site's resources and deploy |
| Storage Blob Data Contributor | the blob container for the state | read and save the Terraform state |
| AcrPush | the container registry | push the image |
| Role Based Access Control Administrator, with a condition that allows only the role AcrPull and only service principals | the container registry | let the Web App pull the image |

**5. Service connection.** In **Project settings → Service connections**, create an **Azure Resource Manager** connection named `<name>-service-connection`. Choose **App registration or managed identity (manual)** with **Workload identity federation**. Azure DevOps shows an issuer and a subject identifier. Choose **Keep as draft** and add both to the app from step 3, under **Certificates & secrets → Federated credentials → Other issuer**. Then open the draft, enter the IDs of the subscription, tenant and app, and choose **Verify and save**.

**6. Approval.** In **Pipelines → Environments**, create `<name>-infra` and add an **Approvals** check with the people who may approve changes in Azure. Do this before the first run, otherwise Azure DevOps creates it without the check.

**7. Pipeline.** Create a pipeline from the existing file `/azure-pipelines.yml` and choose **Save** instead of **Run**. Then add these variables under **Edit → Variables**. They aren't secret, but keep them out of the repository:

| Variable | Value |
|---|---|
| `subscriptionId` | ID of the Azure subscription |
| `resourceGroupName` | resource group from step 2 |
| `containerRegistryName` | name of the registry, without `.azurecr.io` |
| `containerRegistryResourceGroup` | resource group of the registry |
| `tfStateStorageAccount` | storage account for the Terraform state |
| `tfStateContainer` | blob container from step 2 |
| `tfStateResourceGroup` | resource group of the storage account |

### Choose the region and size

**The starter uses the region Austria East and the App Service plan B1.** Check that they suit your Azure subscription, and change them in `production.tfvars` and `staging.tfvars` before the first deploy:

| Setting | Default | What it is |
|---|---|---|
| `location` | `austriaeast` | Azure region of the Web App and the database |
| `app_service_sku` | `B1` | server size: 1 core, 1.75 GB RAM |
| `mysql_sku` | `B_Standard_B1ms` | database size: 1 core, 2 GB RAM |

- **Region:** some subscriptions can't create App Service or MySQL in some regions. These commands show where you can use B1, and which database sizes a region offers:

  ```bash
  az appservice list-locations --sku B1 --linux-workers-enabled --output table
  ```

  ```bash
  az mysql flexible-server list-skus --location austriaeast --output table
  ```

  Choose the region before the first deploy. Changing it later means creating the site and the database again, so the pipeline stops with an error.
- **Size:** you can change both sizes at any time. The site or the database restarts, and no data is lost. If the site is slow, try `B2` first.

### First deploy

1. Check the region and sizes, see [Choose the region and size](#choose-the-region-and-size).
2. Run the pipeline on the `main` or `stage` branch. If it asks for permission to use the service connection or the environment, choose **Permit**.
3. When it waits for approval, read the plan in the **Extensions** tab of the run, then approve it.
4. Open the site and **finish the WordPress installation right away**. Until you do, anyone who finds the address can do it instead of you.
5. Activate your theme and plugin, and set the permalinks to **Post name**, the same as locally.

From then on, every push to `main` or `stage` deploys the site. Changes in Azure still wait for approval, and a run without them skips that step.

### Add a domain

1. Add two DNS records. The values are at the end of the **Terraform apply** log of the first deploy, and of every **Terraform plan** log after it. This example is for `www.example.com`:

   | Type | Name | Value |
   |---|---|---|
   | `CNAME` | `www` | `web_app_hostname` |
   | `TXT` | `asuid.www` | `domain_verification_id` |

   If your DNS provider has a proxy, such as Cloudflare, turn it off for these records. A domain without a subdomain, such as `example.com`, needs an `A` record with the IP address from **Custom domains** of the Web App, and the `TXT` name `asuid`.
2. Set `custom_domain = "www.example.com"` and `custom_domain_certificate = true` in the environment's `.tfvars` file and push. The site then uses the domain, and the `azurewebsites.net` address redirects to it.
3. Replace the old address in the content that is already saved. In the Azure Portal, open **SSH** of the Web App and run:

   ```bash
   runuser -u www-data -- wp search-replace '//<name>.azurewebsites.net' '//www.example.com' --all-tables --path=/var/www/html
   ```

If the domain already has a live site, add only the `TXT` record first and run the pipeline with `custom_domain_certificate = false`. Then change the `CNAME` record, set the certificate to `true` and run it again.

### Connect to the database

The database accepts connections only from Azure. To connect from your computer, start the pipeline by hand and enter your public IP in the field for MySQL. Under **Stages to run**, choose only **Terraform plan** and **Terraform apply**.

- Server: `mysql_host` in the **Terraform plan** log, user `wpadmin`, database `wordpress`. The connection must be encrypted.
- Password: `WP_DB_PASSWORD` under **Environment variables** of the Web App.

When you are done, run it again with `none`.

### Good to know

- **Change Azure only through the Terraform files.** Settings changed in the Azure Portal, such as added environment variables, are undone by the next change.
- **Terraform can't delete the Web App or the database.** The Web App also holds the uploads. If a change would delete one of them, the pipeline stops with an error. To remove an environment on purpose, delete the `prevent_destroy` lines first.
- **Don't change `projectName` after the first deploy.** Terraform would create a second, empty site.
- **Go back to an older version** by choosing its build ID:

  ```bash
  az webapp config set --resource-group <resource group> --name <web app> --linux-fx-version "DOCKER|<registry>.azurecr.io/<name>:production-<build ID>"
  ```

| Error in the pipeline | What to check |
|---|---|
| `No matching federated identity record found` | issuer and subject identifier in step 5 |
| `AuthorizationPermissionMismatch` in Terraform init | the role on the blob container |
| `AuthorizationFailed` for `roleAssignments/write` | the last role in step 4 |
| `denied` or `unauthorized` in Build | the role AcrPush |
| `MissingSubscriptionRegistration` | the resource providers in step 1 |
| the site doesn't start after the first deploy, and the **Log stream** shows an image pull error | Azure needs a few minutes for new roles. Restart the Web App |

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
