<p align="center">
  <h1 align="center">XanaScript Examples</h1>
  <p align="center">Complete, runnable examples for the XanaScript language.</p>
  <p align="center">
    <a href="https://www.npmjs.com/package/xanascript"><img src="https://img.shields.io/npm/v/xanascript.svg?style=flat&color=%23f58b8e" alt="npm"></a>
    <a href="https://github.com/xanascr/xs/blob/main/LICENSE"><img src="https://img.shields.io/github/license/xanascr/xs?style=flat&color=%23f58b8e" alt="License"></a>
    <a href="https://xanascript.xyz"><img src="https://img.shields.io/badge/website-xanascript.xyz-%23f58b8e?style=flat" alt="Website"></a>
  </p>
</p>

Runnable examples written in XanaScript (.xs) covering the full language: syntax, control flow, functions, classes, the built-in ORM, HTTP, the Express-like framework, compile-time macros, tasks, and tests.

## Usage

Requires XanaScript:

```bash
npm install -g xanascript
```

Run any example:

```bash
xana run hello_world.xs
xana run orm.xs
xana run server.xs
```

Run the tests:

```bash
xana test .
```

Run a task defined in `tarefas.xs`:

```bash
xana build-app
```

## Examples

| File | Demonstrates |
|------|--------------|
| [hello_world.xs](hello_world.xs) | Basic syntax |
| [variables_and_operations.xs](variables_and_operations.xs) | Variables and operators |
| [function.xs](function.xs) | Functions |
| [conditional.xs](conditional.xs) | `se-pah` / `ai` |
| [ternary.xs](ternary.xs) | Ternary operator |
| [loop.xs](loop.xs) | `repete-na-moral` loops |
| [while.xs](while.xs) | `repete-enquanto` loops |
| [break_continue.xs](break_continue.xs) | `mete-o-pe` / `segue-o-baile` |
| [array.xs](array.xs) | Arrays |
| [object.xs](object.xs) | Objects |
| [booleans.xs](booleans.xs) | Booleans and logical operators |
| [comparators.xs](comparators.xs) | Comparison operators |
| [compound.xs](compound.xs) | Compound assignment (`+=`, `*=` ...) |
| [operators.xs](operators.xs) | Arithmetic operators and precedence |
| [json.xs](json.xs) | JSON parsing |
| [env.xs](env.xs) | Environment variables |
| [random.xs](random.xs) | `escolhe` random integers |
| [sleep.xs](sleep.xs) | `aguenta-ai` delay |
| [async.xs](async.xs) | Async / timing |
| [http.xs](http.xs) | HTTP client (`stalkeia`) |
| [server.xs](server.xs) | HTTP server (`escuta`) |
| [orm.xs](orm.xs) | Built-in ORM CRUD |
| [try_catch.xs](try_catch.xs) | Error handling |
| [utils.xs](utils.xs) | Module export (`manda-ai`) |
| [express.xs](express.xs) | Express-like framework module |
| [app.xs](app.xs) | Full application using the framework |
| [tarefas.xs](tarefas.xs) | Task runner |
| [test_macros.xs](test_macros.xs) | Compile-time macros |
| [test_math.xs](test_math.xs) | Test suite (`xana test`) |

## Repository

- Core language: [xanascr/xs](https://github.com/xanascr/xs)
- Documentation: [docs](https://github.com/xanascr/xs/tree/main/docs)