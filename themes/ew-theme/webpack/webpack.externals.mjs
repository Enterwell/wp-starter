import path from 'node:path';

// Define all external components used in Gutenberg.
const wplib = [
  'apiFetch',
  'blob',
  'blockEditor',
  'blocks',
  'components',
  'compose',
  'dispatch',
  'data',
  'date',
  'domReady',
  'element',
  'editor',
  'editPost',
  'i18n',
  'keycodes',
  'plugins',
  'richText',
  'url',
  'viewport'
];

/**
 * Transforms camelCase to kebab-case
 * @param str
 * @returns {*}
 */
const kebabize = (str) => str.replace(/[A-Z]+(?![a-z])|[A-Z]/g, ($, ofs) => (ofs ? "-" : "") + $.toLowerCase());

// Add all Gutenberg external libs so you can use it like @wordpress/lib-name.
const externals = (function() {
  const ext = {};
  wplib.forEach((name) => {
    ext[`@wordpress/${kebabize(name)}`] = `wp.${name}`;
  });
  ext['jquery'] = 'jQuery';
  return ext;
})();

// The block editor runs on the React that comes with WordPress, which is not the same version as the
// one bundled for the public pages. Everything in assets/gutenberg must use the WordPress one.
const editorReact = {
  'react': 'React',
  'react-dom': 'ReactDOM',
  'react/jsx-runtime': 'ReactJSXRuntime',
  'react/jsx-dev-runtime': 'ReactJSXRuntime',
};

const gutenbergFolder = path.join('assets', 'gutenberg');

const editorReactExternals = ({context, request}, callback) => {
  if (context.includes(gutenbergFolder) && editorReact[request]) {
    return callback(null, editorReact[request]);
  }

  return callback();
};

export default [externals, editorReactExternals];
