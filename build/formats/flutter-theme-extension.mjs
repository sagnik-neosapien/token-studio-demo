// Style Dictionary format `flutter/theme-extension`.
//
// Emits one Dart file with:
//   - NeoTokenNames: every token path as a const String (for TokenTag and the inspector)
//   - NeoTokenRefs: the reference each token was built from, per theme
//   - NeoTokens: a ThemeExtension with typed fields, const light/dark instances,
//     copyWith, lerp and a `values` map keyed by token path.
//
// Options (file.options):
//   header     comment line at the top of the file
//   className  Dart class name
//   themes     { [themeName]: TransformedToken[] } from each theme's SD run

const KIND = {
  color: 'Color',
  dimension: 'double',
  typography: 'TextStyle',
  shadow: 'List<BoxShadow>',
};

export function flutterThemeExtension({ options }) {
  const { header, className, themes } = options;
  const themeNames = Object.keys(themes);
  const first = themes[themeNames[0]];

  const fields = first
    .filter((t) => KIND[t.$type])
    .map((t) => ({ name: t.name, path: t.path.join('.'), type: KIND[t.$type], $type: t.$type, description: t.$description }));

  for (const name of themeNames) {
    const missing = fields.filter((f) => !themes[name].some((t) => t.path.join('.') === f.path));
    if (missing.length) throw new Error(`Theme "${name}" is missing tokens: ${missing.map((f) => f.path).join(', ')}`);
  }

  const byPath = (tokens) => Object.fromEntries(tokens.map((t) => [t.path.join('.'), t]));
  const L = [];

  L.push(`// ${header}`);
  L.push('// Built by build/build.mjs with Style Dictionary and @tokens-studio/sd-transforms.');
  L.push('// ignore_for_file: lines_longer_than_80_chars, constant_identifier_names');
  L.push('');
  L.push("import 'dart:ui' show lerpDouble;");
  L.push('');
  L.push(`import '${options.materialImport ?? 'package:flutter/material.dart'}';`);
  L.push('');

  L.push('/// Every token path, so widgets can say which token they use.');
  L.push('abstract final class NeoTokenNames {');
  for (const f of fields) L.push(`  static const ${f.name} = '${f.path}';`);
  L.push('}');
  L.push('');

  L.push('/// What each token references in tokens/, per theme. Shown by the token inspector.');
  L.push('abstract final class NeoTokenRefs {');
  for (const name of themeNames) {
    const map = byPath(themes[name]);
    L.push(`  static const Map<String, String> ${name} = {`);
    for (const f of fields) L.push(`    '${f.path}': '${esc(refOf(map[f.path].original.$value))}',`);
    L.push('  };');
  }
  L.push('}');
  L.push('');

  L.push('@immutable');
  L.push(`class ${className} extends ThemeExtension<${className}> {`);
  L.push(`  const ${className}({`);
  for (const f of fields) L.push(`    required this.${f.name},`);
  L.push('  });');
  L.push('');
  for (const f of fields) {
    L.push(`  /// \`${f.path}\`${f.description ? `: ${f.description}` : ''}`);
    L.push(`  final ${f.type} ${f.name};`);
  }
  L.push('');

  for (const name of themeNames) {
    const map = byPath(themes[name]);
    L.push(`  static const ${name} = ${className}(`);
    for (const f of fields) L.push(`    ${f.name}: ${dartValue(map[f.path])},`);
    L.push('  );');
    L.push('');
  }

  L.push('  /// Every token value keyed by its path, for the token inspector.');
  L.push('  Map<String, Object> get values => {');
  for (const f of fields) L.push(`        NeoTokenNames.${f.name}: ${f.name},`);
  L.push('      };');
  L.push('');

  L.push('  @override');
  L.push(`  ${className} copyWith({`);
  for (const f of fields) L.push(`    ${f.type}? ${f.name},`);
  L.push('  }) {');
  L.push(`    return ${className}(`);
  for (const f of fields) L.push(`      ${f.name}: ${f.name} ?? this.${f.name},`);
  L.push('    );');
  L.push('  }');
  L.push('');

  L.push('  @override');
  L.push(`  ${className} lerp(${className}? other, double t) {`);
  L.push(`    if (other is! ${className}) return this;`);
  L.push(`    return ${className}(`);
  for (const f of fields) L.push(`      ${f.name}: ${lerpExpr(f)},`);
  L.push('    );');
  L.push('  }');
  L.push('}');
  L.push('');
  return L.join('\n');
}

function lerpExpr(f) {
  switch (f.type) {
    case 'Color':
      return `Color.lerp(${f.name}, other.${f.name}, t)!`;
    case 'double':
      return `lerpDouble(${f.name}, other.${f.name}, t)!`;
    case 'TextStyle':
      return `TextStyle.lerp(${f.name}, other.${f.name}, t)!`;
    case 'List<BoxShadow>':
      return `BoxShadow.lerpList(${f.name}, other.${f.name}, t)!`;
  }
}

function dartValue(t) {
  const v = t.$value;
  switch (t.$type) {
    case 'color':
      return dartColor(v);
    case 'dimension':
      return num(v);
    case 'typography':
      return (
        'TextStyle(' +
        [
          `fontFamily: '${esc(String(v.fontFamily).split(',')[0].replace(/['"]/g, '').trim())}'`,
          `fontSize: ${num(v.fontSize)}`,
          `fontWeight: FontWeight.w${Math.round(Number(v.fontWeight) / 100) * 100}`,
          v.lineHeight !== undefined ? `height: ${num(v.lineHeight)}` : null,
          v.letterSpacing !== undefined ? `letterSpacing: ${num(v.letterSpacing)}` : null,
        ]
          .filter(Boolean)
          .join(', ') +
        ')'
      );
    case 'shadow': {
      const list = Array.isArray(v) ? v : [v];
      return (
        '[' +
        list
          .map(
            (s) =>
              `BoxShadow(color: ${dartColor(s.color)}, offset: Offset(${num(s.offsetX ?? s.x)}, ${num(s.offsetY ?? s.y)}), blurRadius: ${num(s.blur)}, spreadRadius: ${num(s.spread)})`,
          )
          .join(', ') +
        ']'
      );
    }
  }
  throw new Error(`No Dart mapping for ${t.path.join('.')} ($type ${t.$type})`);
}

// "#RRGGBB", "#RRGGBBAA", "#RGB" or "rgba(r, g, b, a)" -> Color(0xAARRGGBB)
function dartColor(input) {
  const s = String(input).trim();
  let r, g, b, a = 255;
  const rgba = s.match(/^rgba?\(\s*([\d.]+)[ ,]+([\d.]+)[ ,]+([\d.]+)(?:[ ,/]+([\d.]+%?))?\s*\)$/i);
  if (rgba) {
    [r, g, b] = rgba.slice(1, 4).map(Number);
    if (rgba[4] !== undefined) a = Math.round((rgba[4].endsWith('%') ? parseFloat(rgba[4]) / 100 : Number(rgba[4])) * 255);
  } else {
    let hex = s.replace('#', '');
    if (hex.length === 3) hex = hex.split('').map((c) => c + c).join('');
    if (!/^[0-9a-f]{6}([0-9a-f]{2})?$/i.test(hex)) throw new Error(`Unsupported colour value: ${s}`);
    r = parseInt(hex.slice(0, 2), 16);
    g = parseInt(hex.slice(2, 4), 16);
    b = parseInt(hex.slice(4, 6), 16);
    if (hex.length === 8) a = parseInt(hex.slice(6, 8), 16);
  }
  const h = (n) => n.toString(16).padStart(2, '0').toUpperCase();
  return `Color(0x${h(a)}${h(r)}${h(g)}${h(b)})`;
}

function num(v) {
  const n = parseFloat(String(v));
  if (Number.isNaN(n)) throw new Error(`Not a number: ${v}`);
  return Number.isInteger(n) ? `${n}.0` : String(n);
}

// A readable reference for the inspector. Composites list their references,
// or their raw parts in a fixed order when they have none.
export function refOf(v) {
  if (v === null || typeof v !== 'object') return String(v);
  const refs = Object.values(v).filter((x) => String(x).includes('{'));
  if (refs.length) return refs.join(' · ');
  const order = ['offsetX', 'offsetY', 'x', 'y', 'blur', 'spread', 'color', 'fontFamily', 'fontWeight', 'fontSize', 'lineHeight'];
  return order.filter((k) => v[k] !== undefined).map((k) => v[k]).join(' ');
}
const esc = (s) => String(s).replace(/\\/g, '\\\\').replace(/'/g, "\\'").replace(/\$/g, '\\$');
