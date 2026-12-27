// Reads architecture.yml directly. Copy to the project root as .dependency-cruiser.cjs.
const fs = require("node:fs");
const yaml = require("js-yaml");

const { root = "src", modules } = yaml.load(fs.readFileSync("architecture.yml", "utf8"));
const names = modules.map((m) => m.name);
const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
const R = esc(root);

const undeclared = fs
  .readdirSync(root, { withFileTypes: true })
  .filter((e) => e.isDirectory() && !names.includes(e.name))
  .map((e) => e.name);
if (undeclared.length) {
  throw new Error(`Folders under ${root}/ missing from architecture.yml: ${undeclared.join(", ")}`);
}

const error = (name, from, to) => ({ name, severity: "error", from, to });

const forbidden = [
  error("no-cycles", {}, { circular: true }),
  error("unresolvable", {}, { couldNotResolve: true }),
];

for (const m of modules) {
  const own = `^${R}/${esc(m.name)}/`;
  const denied = names.filter((n) => n !== m.name && !(m.dependsOn || []).includes(n));
  if (denied.length) {
    forbidden.push(
      error(`${m.name}-undeclared-dependency`, { path: own }, { path: `^${R}/(${denied.map(esc).join("|")})/` })
    );
  }
  forbidden.push(error(`${m.name}-internal-is-private`, { pathNot: own }, { path: `${own}internal/` }));
}

module.exports = {
  forbidden,
  options: {
    doNotFollow: { path: "node_modules" },
    tsPreCompilationDeps: true,
    ...(fs.existsSync("tsconfig.json") ? { tsConfig: { fileName: "tsconfig.json" } } : {}),
  },
};
