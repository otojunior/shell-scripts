#!/usr/bin/env python3

import argparse
import subprocess
import sys
from pathlib import Path


def dump_dconf():
    """Executa dconf dump e retorna o conteúdo."""
    try:
        result = subprocess.run(
            ["dconf", "dump", "/org/gnome/"],
            capture_output=True,
            text=True,
            check=True,
        )
        return result.stdout

    except FileNotFoundError:
        sys.exit("Erro: comando 'dconf' não encontrado.")

    except subprocess.CalledProcessError as e:
        sys.exit(f"Erro ao executar dconf: {e.stderr.strip()}")


def sort_dconf(content):
    """Ordena seções e chaves alfabeticamente."""
    sections = {}
    current_section = None

    for line in content.splitlines():
        line = line.strip()

        if not line:
            continue

        if line.startswith("[") and line.endswith("]"):
            current_section = line
            sections[current_section] = {}

        elif current_section is not None and "=" in line:
            key, value = line.split("=", 1)
            sections[current_section][key.strip()] = value.strip()

    output = []

    for section in sorted(sections, key=str.casefold):
        output.append(section)

        for key in sorted(sections[section], key=str.casefold):
            output.append(f"{key}={sections[section][key]}")

        output.append("")

    return "\n".join(output).rstrip() + "\n"


def main():
    parser = argparse.ArgumentParser(
        description="Exporta configurações dconf do GNOME em ordem alfabética."
    )

    parser.add_argument(
        "output",
        type=Path,
        help="Arquivo de saída."
    )

    args = parser.parse_args()

    content = dump_dconf()
    sorted_content = sort_dconf(content)

    try:
        args.output.write_text(sorted_content, encoding="utf-8")
        print(f"Arquivo gerado: {args.output}")

    except OSError as e:
        sys.exit(f"Erro ao gravar arquivo: {e}")


if __name__ == "__main__":
    main()
