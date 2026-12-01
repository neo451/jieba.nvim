-- luacheck: ignore 113
---@diagnostic disable: undefined-global
c_module "cppjieba" {
    use_globals = true,
    include "jieba.h",
    object "Jieba" {
        userdata_type = "simple",
        constructor {
            c_call "Jieba" "NewJieba" { "const char *", "dict_path",
                "const char *", "model_path", "const char *", "user_dict_path",
                "const char *", "idf_path", "const char *", "stop_word_path" },
        },
        destructor "delete" {
            c_method_call "void" "FreeJieba" {}
        },
        method "cut" {
            var_in { "const char *", "s" },
            var_out { "<any>", "words" },
            c_source "pre" [[
    size_t len;
    int i;
    CJiebaWord *x, *words;
]],
            c_source [[
  len = strlen(${s});
  words = Cut(${this}, ${s}, len);
  lua_newtable(L);
  for (i = 1, x = words; x && x->word; x++) {
      lua_pushlstring(L, x->word, x->len);
      lua_rawseti(L, -2, i++);
  }
  FreeWords(words);
]],
        }
    },
}
