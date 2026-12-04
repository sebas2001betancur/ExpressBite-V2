#!/usr/bin/env python3
"""Comprueba las reglas de dependencia de Clean Architecture en ExpressBites."""

from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
IMPORT_RE = re.compile(r"^\s*import\s+['\"]([^'\"]+)['\"]", re.MULTILINE)


def dart_files(folder: str) -> list[Path]:
    return sorted((ROOT / folder).rglob("*.dart"))


def imports(path: Path) -> list[str]:
    return IMPORT_RE.findall(path.read_text(encoding="utf-8"))


def main() -> int:
    errors: list[str] = []

    for path in dart_files("lib/domain"):
        for imported in imports(path):
            forbidden = (
                imported.startswith("package:flutter/"),
                imported.startswith("package:cloud_firestore/"),
                imported.startswith("package:firebase_"),
                imported.startswith("package:sqflite/"),
                imported.startswith("package:path/"),
                "package:express_bites/data/" in imported,
                "package:express_bites/presentation/" in imported,
            )
            if any(forbidden):
                errors.append(
                    f"Dominio dependiente de infraestructura: {path.relative_to(ROOT)} -> {imported}"
                )

    for path in dart_files("lib/presentation"):
        for imported in imports(path):
            if "package:express_bites/data/" in imported:
                errors.append(
                    f"Presentación importa Data: {path.relative_to(ROOT)} -> {imported}"
                )

    presentation_text = "\n".join(
        path.read_text(encoding="utf-8") for path in dart_files("lib/presentation")
    )
    if "package:flutter_riverpod/flutter_riverpod.dart" not in presentation_text:
        errors.append("Presentation no declara uso de flutter_riverpod")
    if "extends Notifier<" not in presentation_text:
        errors.append("No se encontraron ViewModels basados en Notifier")
    for legacy in ("extends ChangeNotifier", "ListenableBuilder", "FamilyNotifier"):
        if legacy in presentation_text:
            errors.append(f"Se encontró patrón de estado obsoleto en Presentation: {legacy}")

    pubspec = (ROOT / "pubspec.yaml").read_text(encoding="utf-8")
    if "flutter_riverpod: 3.5.0" not in pubspec:
        errors.append("pubspec.yaml no fija flutter_riverpod 3.5.0")

    if errors:
        print("FALLÓ la regla de dependencias/estado:\n")
        print("\n".join(f"- {error}" for error in errors))
        return 1

    print("OK: Domain no depende de Flutter ni de infraestructura.")
    print("OK: Presentation no importa implementaciones de Data.")
    print("OK: ViewModels de Presentation usan Riverpod Notifier.")
    print("OK: no quedan ChangeNotifier/ListenableBuilder/FamilyNotifier en Presentation.")
    print("OK: la dirección de dependencias respeta las capas internas.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
