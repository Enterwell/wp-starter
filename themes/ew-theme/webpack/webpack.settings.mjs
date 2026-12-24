import os from 'node:os';
import path from 'node:path';
import themeConfig from '../theme-config.json' with {type: 'json'};

const currentDir = import.meta.dirname;

/**
 * Gets the local IP address or 127.0.0.1
 * It returns the first address that starts with 192.168.
 * @returns string
 */
function getLocalIp() {
  var interfaces = os.networkInterfaces();
  var addresses = [];
  for (var k in interfaces) {
      for (var k2 in interfaces[k]) {
          var address = interfaces[k][k2];
          if (address.family === 'IPv4' && !address.internal) {
              addresses.push(address.address);
          }
      }
  }

  // Iterates over the addreses
  for (const address of addresses) {
    if (address.startsWith('192.168.')) {
      return address;
    }
  }

  // Default - returns home address
  return 'localhost';
}

const PATHS = {
  root: path.join(currentDir, '../'),
  assets: path.join(currentDir, '../assets'),
  styles: path.join(currentDir, '../assets/styles'),
  fonts: path.join(currentDir, '../assets/styles/fonts'),
  scripts: path.join(currentDir, '../assets/js'),
  build: path.join(currentDir, '../assets/dist'),
  gutenberg: path.join(currentDir, '../assets/gutenberg')
};

/**
 * Settings for webpack dev server.
 *
 * @link https://webpack.js.org/configuration/dev-server/
 * @type {{port: number, host: string}}
 */
const MY_IP = getLocalIp();
const WebpackDevServerSettings = {
  port: themeConfig.webpackPort,
  host: '0.0.0.0'
};

/**
 * Settings for app server. App server is server
 * that serves our main app (apache/nginx server for PHP files)
 *
 * @type {{address: string}}
 */
const WebAppServerSettings = {
  address: themeConfig.webAppServerAddress + '/',
  themeName: themeConfig.themeName
};

export {
  PATHS,
  WebpackDevServerSettings,
  WebAppServerSettings
};
