load("@rules_nvim//nvim:defs.bzl", "nvim_lua_library")

nvim_lua_library(
    name = "test",
    srcs = glob(["*.lua"]),
    lua_path_root = "//lua:lua_path_root",
    visibility = [
        "//test:__subpackages__",
    ],
)
