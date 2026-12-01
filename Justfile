set shell := ["zsh", "-euo", "pipefail", "-c"]
set script-interpreter := ["zsh", "-euo", "pipefail"]

UPSTREAM_REPO := "https://raw.githubusercontent.com/iloveitaly/llm-ide-rules/master"

# pull latest rules from upstream repository
pull-upstream:
    just _retrieve .github/copilot-instructions.md
    just _retrieve .github/instructions/python.instructions.md
    just _retrieve .github/instructions/justfiles.instructions.md
    just _retrieve .github/instructions/mise.instructions.md
    uvx llm-ide-rules implode github
    uvx llm-ide-rules explode

[script]
_retrieve path:
    echo "Downloading {{UPSTREAM_REPO}}/{{path}} -> {{path}}"
    mkdir -p "$(dirname "{{path}}")"
    curl -fsSL "{{UPSTREAM_REPO}}/{{path}}" --output "{{path}}"

# sync repository metadata with github
github-repo-set-metadata:
    gh repo edit \
        --description "$(jq -r '.description' metadata.json)" \
        --homepage "$(jq -r '.homepage' metadata.json)" \
        --add-topic "$(jq -r '.keywords | join(",")' metadata.json)"