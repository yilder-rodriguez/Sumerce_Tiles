#!/usr/bin/env python3
"""Mete las canciones de este computador en el .ipa que compila GitHub.

Los audios no se suben al repositorio, asi que el .ipa llega sin musica.
Uso: python3 recursos/poner_musica.py ~/Descargas/sumerce-tiles-iphone.zip
"""

import io
import sys
import zipfile
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
CANCIONES = RAIZ / "assets" / "canciones"
DENTRO = "Payload/Runner.app/Frameworks/App.framework/flutter_assets/assets/canciones/"
SALIDA = RAIZ / "build" / "sumerce_tiles.ipa"


def leer_ipa(ruta: Path) -> bytes:
    """Acepta el .ipa o el .zip que descarga GitHub."""
    if ruta.suffix != ".zip":
        return ruta.read_bytes()
    with zipfile.ZipFile(ruta) as paquete:
        ipas = [n for n in paquete.namelist() if n.endswith(".ipa")]
        if not ipas:
            sys.exit("Ese .zip no trae ningun .ipa.")
        return paquete.read(ipas[0])


def main() -> None:
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    ruta = Path(sys.argv[1]).expanduser()
    if not ruta.is_file():
        sys.exit(f"No encuentro {ruta}")

    datos = io.BytesIO(leer_ipa(ruta))
    puestas = 0
    faltan = []
    with zipfile.ZipFile(datos, "a") as ipa:
        nombres = set(ipa.namelist())
        for audio in sorted(CANCIONES.glob("*/audio.ogg")):
            carpeta = DENTRO + audio.parent.name + "/"
            if carpeta + "notas.json" not in nombres:
                faltan.append(audio.parent.name)
            elif carpeta + "audio.ogg" not in nombres:
                ipa.write(audio, carpeta + "audio.ogg", zipfile.ZIP_STORED)
                puestas += 1

    SALIDA.parent.mkdir(exist_ok=True)
    SALIDA.write_bytes(datos.getvalue())
    print(f"Listo: {puestas} canciones en {SALIDA}")
    if faltan:
        print("No estan en ese .ipa (falta subirlas y compilar otra vez):")
        print("  " + ", ".join(faltan))


if __name__ == "__main__":
    main()
