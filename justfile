alias p := preview

[private]
default:
    @just --list

# Preview Markdown with go-grip (optional file path and flags).
preview *args:
    go-grip {{args}}
