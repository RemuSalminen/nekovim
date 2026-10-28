vim.filetype.add({
  filename = {
    ["compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-bake.hcl"] = "hcl.docker-bake",
    ["docker-bake.override.hcl"] = "hcl.docker-bake",
  },
})

return {
  {
    "docker_language_server",
    for_cat = "docker",
    lsp = {
      filetypes = { "dockerfile", "yaml.docker-compose", "hcl.docker-bake" },
      cmd = { "docker-language-server", "start", "--stdio" },
      root_markers = { "Dockerfile", "docker-compose.yaml", "docker-compose.yml", "compose.yaml", "compose.yml", "docker-bake.json", "docker-bake.hcl", "docker-bake.override.json", "docker-bake.override.hcl" },
    },
  },
}
