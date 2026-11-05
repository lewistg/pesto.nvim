load("//tools/rules_nvim_lua:defs.bzl", "nvim_environment", "nvim_lua_binary", "nvim_lua_test")

nvim_environment(
    name = "nvim_env",
    plugins = [
        "//tools/rules_nvim_lua/tests/nvim_plugin/foo.nvim",
    ],
)

nvim_lua_test(
    name = "specs",
    srcs = glob(["*_spec.lua"]),
    data = [
        ":nvim_env",
    ],
    deps = [
        "//tools/rules_nvim_lua/lua/nvim_environment",
    ],
)
