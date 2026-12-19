// Builds every platform's token output from tokens/ (Tokens Studio, multi-file sync).
//
//   npm run tokens         write the generated files
//   npm run tokens:check   fail if the generated files are out of date
//
// Outputs
//   web/src/tokens.css            CSS custom properties: light on :root, dark on [data-theme="dark"]
//   web/src/tokens.meta.json      token name -> CSS var, value and reference (for the web token inspector)
//   app/lib/theme/tokens.g.dart   NeoTokens ThemeExtension with const light and dark instances

import { readFile, writeFile, mkdir } from 'node:fs/promises';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import StyleDictionary from 'style-dictionary';
import { register, permutateThemes, getTransforms } from '@tokens-studio/sd-transforms';
import { flutterThemeExtension, refOf } from './formats/flutter-theme-extension.mjs';

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const check = process.argv.includes('--check');

register(StyleDictionary, { excludeParentKeys: false });
StyleDictionary.registerFormat({ name: 'flutter/theme-extension', format: flutterThemeExtension });

const HEADER = 'GENERATED FILE. Do not edit. Source: tokens/ (run `npm run tokens`)';

// Tokens from the primitives set that only exist to be referenced: palette and font parts.
const isPaletteOrFontPart = (t) => t.path[0] === 'color' || t.path[0] === 'font';
const isPrimitive = (t) => /primitives\.json$/.test(t.filePath);

function configFor(theme, tokensets) {
  return {
    source: tokensets.map((set) => `${root}/tokens/${set}.json`),
    preprocessors: ['tokens-studio'],
    log: { verbosity: 'silent', warnings: 'disabled' },
    platforms: {
      css: {
        transformGroup: 'tokens-studio',
        transforms: ['name/kebab'],
        files: [
          {
            destination: `${theme}.css`,
            format: 'css/variables',
            // Dark only overrides what changes between modes.
            filter: theme === 'light' ? undefined : (t) => !isPrimitive(t),
            options: {
              selector: theme === 'light' ? ':root' : '[data-theme="dark"]',
              showFileHeader: false,
            },
          },
        ],
      },
      // Same token math and references, but numbers stay unit-less for Dart.
      flutter: {
        transforms: [...getTransforms({ platform: 'css' }).filter((t) => t !== 'ts/size/px'), 'name/camel'],
      },
    },
  };
}

async function main() {
  const $themes = JSON.parse(await readFile(`${root}/tokens/$themes.json`, 'utf-8'));
  const themes = permutateThemes($themes); // { light: [...sets], dark: [...sets] }

  const css = [];
  const flutterTokens = {};
  for (const [theme, sets] of Object.entries(themes)) {
    const sd = new StyleDictionary(configFor(theme, sets));
    const [file] = await sd.formatPlatform('css');
    css.push(file.output.trim());
    const dict = await sd.getPlatformTokens('flutter');
    flutterTokens[theme] = dict.allTokens.filter((t) => !isPaletteOrFontPart(t));
  }

  // One more SD run renders the Dart file through our own registered format,
  // handing it every theme's transformed tokens.
  const dartSd = new StyleDictionary({
    ...configFor('light', themes.light),
    platforms: {
      flutter: {
        ...configFor('light', themes.light).platforms.flutter,
        files: [
          {
            destination: 'tokens.g.dart',
            format: 'flutter/theme-extension',
            options: {
              header: HEADER,
              className: 'NeoTokens',
              // Flutter 3.47+ ships Material as package:material_ui.
              materialImport: 'package:material_ui/material_ui.dart',
              themes: flutterTokens,
            },
          },
        ],
      },
    },
  });
  const [dart] = await dartSd.formatPlatform('flutter');

  const outputs = {
    'web/src/tokens.css': `/* ${HEADER} */\n\n${css.join('\n\n')}\n`,
    'web/src/tokens.meta.json': JSON.stringify(meta(flutterTokens), null, 2) + '\n',
    'app/lib/theme/tokens.g.dart': dart.output,
  };

  let stale = [];
  for (const [path, content] of Object.entries(outputs)) {
    const abs = `${root}/${path}`;
    if (check) {
      const current = await readFile(abs, 'utf-8').catch(() => null);
      if (current !== content) stale.push(path);
    } else {
      await mkdir(dirname(abs), { recursive: true });
      await writeFile(abs, content);
      console.log(`✔ ${path}`);
    }
  }
  if (check) {
    if (stale.length) {
      console.error(`✘ Generated token files are out of date:\n  ${stale.join('\n  ')}\nRun \`npm run tokens\` and commit the result.`);
      process.exit(1);
    }
    console.log('✔ Generated token files are up to date');
  }
}

// For the web inspector: token path -> CSS variable and, per theme, the reference it was built from.
function meta(themes) {
  const out = {};
  for (const [theme, tokens] of Object.entries(themes)) {
    for (const t of tokens) {
      const path = t.path.join('.');
      out[path] ??= { cssVar: `--${t.path.map(kebab).join('-')}` };
      out[path][theme] = refOf(t.original.$value);
    }
  }
  return out;
}
const kebab = (s) => s.replace(/([a-z0-9])([A-Z])/g, '$1-$2').toLowerCase();

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
