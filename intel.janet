# Pure-Janet JetBrains-style language intelligence for zig.

(def- zig-keywords ["addrspace" "align" "allowzero" "and" "anyframe" "anytype" "asm" "async" "await" "break" "callconv" "catch" "comptime" "const" "continue" "defer" "else" "enum" "errdefer" "error" "export" "extern" "false" "fn" "for" "if" "inline" "linksection" "noalias" "noinline" "nosuspend" "null" "opaque" "or" "orelse" "packed" "pub" "resume" "return" "struct" "suspend" "switch" "test" "threadlocal" "true" "try" "undefined" "union" "unreachable" "var" "volatile" "while"])
(def- zig-stdlib ["std.debug.print" "std.mem.eql" "std.ArrayList" "std.StringHashMap" "std.testing.expect" "std.testing.expectEqual" "@import" "@as" "@intCast"])
(def- zig-symbol-rules [["fn " "function"] ["pub fn " "function"] ["const " "constant"] ["pub const " "constant"]])
(def- zig-import-prefixes ["@import("])

(lang-intel/define "zig"
  {:keywords zig-keywords
    :completions (janet-intel/context-completions "zig" zig-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "zig" buf path text zig-symbol-rules zig-import-prefixes))
    :hover (janet-intel/hover-with-ast "zig")
    :inspections [(janet-intel/todo-inspection "zig")
                  (janet-intel/trailing-ws-inspection "zig")]
    :intentions [(janet-intel/flip-eq-intention "zig")
                 (janet-intel/doc-comment-intention "zig" "///")]})
