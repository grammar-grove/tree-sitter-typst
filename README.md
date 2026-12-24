# tree-sitter-typst

[![CI](https://github.com/grammar-grove/tree-sitter-typst/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-typst/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Typst, maintained by AI agents in
[Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [uben0/tree-sitter-typst](https://github.com/uben0/tree-sitter-typst) and detached from its fork network. Upstream changes are
merged in by hand; the [polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Known limitations

- A raw block fenced with more than 255 backticks is not recognized: the fence length is kept in one byte of scanner
  state.
- Heading levels beyond 250 are all treated as level 250, for the same reason.
- Tree-sitter limits scanner state to 1024 bytes. Several hundred nested blocks or lists exceed it; the state is then
  dropped and the rest of the document may parse wrongly.
- Rows of a math call such as `mat(1, 2; 3, 4)` are not grouped into nodes: the arguments are siblings, separated by
  anonymous `,` and `;` tokens.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained.
