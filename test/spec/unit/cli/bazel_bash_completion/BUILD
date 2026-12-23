load("@rules_nvim//nvim:defs.bzl", "nvim_lua_test")

nvim_lua_test(
    name = "specs",
    srcs = glob([
        "*_spec.lua",
    ]),
    deps = [
        "//lua/pesto/cli/bazel_bash_completion",
        "//lua/pesto/cli/bazel_bash_completion/test",
    ],
)
