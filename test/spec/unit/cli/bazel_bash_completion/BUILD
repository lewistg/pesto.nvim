load("//tools/rules_nvim_lua:defs.bzl", "nvim_lua_test")

nvim_lua_test(
    name = "specs",
    srcs = glob([
        "*_spec.lua",
    ]),
    lua_path_roots = [
        "//lua:lua_path_root",
    ],
    deps = [
        "//lua/pesto/cli/bazel_bash_completion",
        "//lua/pesto/cli/bazel_bash_completion/test",
    ],
)
