load("@rules_nvim//nvim:defs.bzl", "nvim_lua_path_root", "nvim_lua_library")

nvim_lua_library(
    name = "plugin",
    srcs = glob(["*.lua"]),
    lua_path_root = ":lua_path_root",
    visibility = [
        "//visibility:public",
    ],
    deps = [
        "//lua/pesto",
    ],
)

nvim_lua_path_root(
    name = "lua_path_root",
)
