import {globSync} from 'node:fs';
// Import Encore
import Encore from '@symfony/webpack-encore';
// Import open plugin
import {WebpackOpenBrowser} from 'webpack-open-browser';
// Import settings
import * as settings from './webpack.settings.mjs';
// Import externals
import externals from './webpack.externals.mjs';

// Environment setup
if (!Encore.isRuntimeEnvironmentConfigured()) {
  Encore.configureRuntimeEnvironment(process.env.NODE_ENV || 'dev');
}

// Public path of the built files.
// In development Encore prefixes it with the dev server address (--public in the package.json "start" script).
const publicPath = `/wp-content/themes/${settings.WebAppServerSettings.themeName}/assets/dist`;

////////////////////////////////////////////////////
// Finds all scripts inside /js folder
const scriptEntries = globSync('**/*.{js,jsx}', {
  'cwd': settings.PATHS.scripts
});

// Adds each script as separate script entry
scriptEntries.forEach((file) => {
  const filePath = settings.PATHS.scripts + '/' + file;
  const name = file.replace(/(\.jsx)|(\.js)/, '');
  Encore.addEntry(name, filePath);
});
////////////////////////////////////////////////////

////////////////////////////////////////////////////
// Finds all gutenberg format type scripts
const gutenbergFormatTypeScriptEntries = globSync('format-types/**/*.js', {
  'cwd': settings.PATHS.gutenberg
});

// Combines gutenberg format type scripts in one entry
let gutenbergFormatTypeScripts = [];
gutenbergFormatTypeScriptEntries.forEach((file) => {
  const filePath = settings.PATHS.gutenberg + '/' + file;
  gutenbergFormatTypeScripts.push(filePath);
});

// Add gutenberg format type scripts as one entry if any
gutenbergFormatTypeScripts.length && Encore.addEntry('gutenberg_admin_format_types', gutenbergFormatTypeScripts);
////////////////////////////////////////////////////

////////////////////////////////////////////////////
// Finds all gutenberg component scripts
const gutenbergComponentScriptEntries = globSync('components/**/*.js', {
  'cwd': settings.PATHS.gutenberg
});

// Combines gutenberg component scripts in one entry
let gutenbergComponentScripts = [];
gutenbergComponentScriptEntries.forEach((file) => {
  const filePath = settings.PATHS.gutenberg + '/' + file;
  gutenbergComponentScripts.push(filePath);
});

// Add gutenberg component scripts as one entry if any
gutenbergComponentScripts.length && Encore.addEntry('gutenberg_admin_components', gutenbergComponentScripts);
////////////////////////////////////////////////////

////////////////////////////////////////////////////
// Finds all public gutenberg block scripts
const gutenbergBlockScriptEntries = globSync('blocks/**/*.js', {
  'cwd': settings.PATHS.gutenberg,
  'exclude': [
    '**/admin/**',
  ]
});

// Adds each public gutenberg block script as separate script entry
gutenbergBlockScriptEntries.forEach((file) => {
  const filePath = settings.PATHS.gutenberg + '/' + file;
  const name = file.replace(/(\.jsx)|(\.js)/, '');
  Encore.addEntry(name, filePath);
});
////////////////////////////////////////////////////

// Encore settings setup
Encore
  .setOutputPath(settings.PATHS.build)

  .setPublicPath(publicPath)

  .cleanupOutputBeforeBuild()

  // Gutenberg admin script entry
  .addEntry('gutenberg_admin_blocks', settings.PATHS.gutenberg + '/index.js')

  // Admin styles entry
  .addStyleEntry('editor_styles', settings.PATHS.styles + '/common/editor.scss')

  .enableSingleRuntimeChunk()

  .enableBuildNotifications()

  .enableSourceMaps(!Encore.isProduction())

  .enableVersioning(Encore.isProduction())

  .configureBabel(config => {
    config.plugins.push(['@babel/plugin-proposal-decorators', {'version': '2023-11'}]);
  })

  .addExternals(externals)

  .enableSassLoader()

  // Keep "import styles from './file.module.scss?module'" working
  .configureCssLoader((options) => {
    if (options.modules) {
      options.modules = {...options.modules, namedExport: false, exportLocalsConvention: 'as-is'};
    }
  })

  // The WordPress JSX runtime has no development version
  .enableReactPreset((options) => {
    options.development = false;
  })

  // Encore doesn't minify CSS by default
  .configureCssMinimizerPlugin((options, MinimizerPlugin) => {
    options.minify = MinimizerPlugin.lightningCssMinify;
  })

  .addPlugin(new WebpackOpenBrowser({
    url: settings.WebAppServerSettings.address
  }))

  .configureDevServerOptions(options => {
    options.allowedHosts = 'all';
    // Replaces the Access-Control-Allow-Origin header set by Encore
    options.allowedOrigins = 'all';
    delete options.headers;
    options.host = `${settings.WebpackDevServerSettings.host}`;
    options.port = `${settings.WebpackDevServerSettings.port}`;
    options.liveReload = true;
    options.static = {
      watch: false
    };
    options.watchFiles = {
      paths: [
        '../**/*.twig',
        '../**/*.php'
      ],
    };
    options.server = {
      type: 'https',
      options: {
        key: '/etc/nginx/ssl/local.key',
        cert: '/etc/nginx/ssl/local.crt'
      }
    }
    delete options.client;
  })
;

export default await Encore.getWebpackConfig();
