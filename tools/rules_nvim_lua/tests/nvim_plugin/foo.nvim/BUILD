load("//tools/rules_nvim_lua:defs.bzl", "nvim_plugin")

nvim_plugin(
    name = "foo.nvim",
    deps = [
        "//tools/rules_nvim_lua/tests/nvim_plugin/foo.nvim/lua/foo",
    ],
    visibility = [
        "//tools/rules_nvim_lua/tests/nvim_plugin:__subpackages__"
    ]
)
