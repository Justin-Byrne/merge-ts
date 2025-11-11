# 🧩 TypeScript Merger — merge-ts.sh

### Merge all your TypeScript files into one clean, readable file — fast, safe, and portable.

---

## 🚀 Overview

`merge-ts.sh` is a **lightweight Bash script** that recursively merges all `.ts` (TypeScript) files from a given directory into a **single combined file**, adding **clear headers** for each source file.

It is especially useful for:
- 📘 **AI code analysis** — providing a unified context file.
- 🧑‍💻 **Developers** reviewing or auditing large codebases.
- ⚙️ **Preprocessing** TypeScript projects for documentation, search indexing, or NLP tasks.

This tool is **fully compatible with Bash 3.2.57**, making it ideal for **macOS and legacy Unix systems**.

---

## ✨ Features

| Feature | Description |
|----------|-------------|
| 🧩 **Single-file merge** | Combines all `.ts` files into one consolidated output |
| 🧾 **Readable headers** | Each file is wrapped in clear begin/end markers with paths |
| 📁 **Preserves directory structure** | Shows relative paths like `utils/math/add.ts` |
| 🧪 **Optional test inclusion** | Excludes test files by default, include them with `--include-tests` |
| 💬 **Progress display** | Shows `[current/total]` progress for every file merged |
| 🧱 **Bash 3.2.57 compatible** | No modern Bash dependencies — runs anywhere |
| 🔄 **Deterministic output** | Files are merged in sorted order for reproducibility |

---

## 🧰 Requirements

- **Bash 3.2.57 or later**  
  (default on macOS, widely available on Linux)
- **TypeScript project directory** containing `.ts` files

No other dependencies are required.

---

## ⚙️ Installation

Clone or download the script into your project:


```bash
curl -O https://raw.githubusercontent.com/Justin-Byrne/merge-ts/merge-ts.sh
chmod +x merge-ts.sh
```

You can also move it to a directory in your PATH for global use:

```bash
sudo mv merge-ts.sh /usr/local/bin/merge-ts
```

---

## 🧩 Usage

### Basic Merge (exclude tests)

```bash
./merge-ts.sh ./src merged.ts
```

This command will:
- Recursively search for `.ts` files in `./src`
- Exclude test files (`*.spec.ts`, `*.test.ts`, and `__tests__/`)
- Merge them into a single output file named `merged.ts`

### Include Tests

```bash
./merge-ts.sh --include-tests ./src merged-all.ts
```

This includes all TypeScript files, including tests.

---

## 📂 Example Output

```typescript
// ----------------------------------------------------
// BEGIN FILE: utils/math/add.ts
// FULL PATH: /Users/dev/project/src/utils/math/add.ts
// ----------------------------------------------------

export function add(a: number, b: number): number {
  return a + b;
}

// END FILE: utils/math/add.ts
```

Each file is neatly wrapped in **begin/end comments** with both its relative and full path.

---

## 🧩 Example Terminal Output

```bash
$ ./merge-ts.sh ./src merged.ts
🔧 Starting merge of 12 TypeScript files...

📄 [1/12] Merging: index.ts
📄 [2/12] Merging: utils/math/add.ts
📄 [3/12] Merging: utils/math/subtract.ts
...
✅ Done! Merged 12 TypeScript files into: merged.ts
```

---

## 🧠 Design Philosophy

- **Clarity over cleverness** — readable output for humans and AI agents.
- **No dependencies** — portable across environments.
- **Deterministic results** — predictable and reproducible merges.
- **LLM-friendly** — creates a clean, structured corpus for model input.

---

## 🧱 File Structure Example

If your project looks like this:

```
src/
├── index.ts
├── components/
│   ├── Header.ts
│   └── Footer.ts
├── utils/
│   ├── math/
│   │   ├── add.ts
│   │   └── subtract.ts
│   └── string.ts
└── __tests__/
    └── utils.test.ts
```

Running:

```bash
./merge-ts.sh ./src merged.ts
```

…will merge everything **except** the `__tests__` folder, producing a single `merged.ts` with sections clearly labeled for each file.

---

## 🧾 Output Header Example

At the top of your merged file:

```typescript
// ====================================================
// Combined TypeScript File
// Generated on: Mon Nov 11 10:45:00 PST 2025
// Source directory: ./src
// Excluding test files (*.spec.ts, *.test.ts, __tests__/)
// ====================================================
```

---

## ⚠️ Notes

- The script **does not compile** or **resolve imports** — it simply merges files as-is.
- Ideal for **static analysis**, **context preparation**, or **offline review**.
- For large repositories, output files can exceed tens of thousands of lines — use with care.

---

## 🧱 Example Use Cases

| Use Case | Description |
|-----------|-------------|
| 🧠 AI Model Input | Combine entire TypeScript codebases for model analysis or embedding |
| 🔍 Static Analysis | Easier searching and auditing of all project code in one place |
| 📚 Documentation | Generate a full project snapshot for technical documentation |
| 🧪 Offline Review | Merge and inspect codebases in environments without build tools |
