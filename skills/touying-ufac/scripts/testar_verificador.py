#!/usr/bin/env python3
"""Testes do verificar_deck.py que não precisam de PDF, rodados por scripts/local.sh.

FIGURA_ALINHADA: num deck de casos, o verificador aponta exatamente as linhas marcadas com "// aponta" (os comentários
não entram na verificação) e nenhuma outra: a imagem da Parte, a do #ending-slide, a de um #figure (também dentro de
#pad ou de uma coluna), o texto centrado e uma linha comentada ficam de fora.
"""
import os
import sys
import tempfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import verificar_deck as v  # noqa: E402

CASOS = """\
= Parte
#align(center, image("assets/fotos/parte.jpg"))

== Casos
#align(center, include "figures/graphs/soc.typ") // aponta
#align(center)[ // aponta
  #image("assets/fotos/a.jpg")
]
#align(center + horizon, image("assets/fotos/a.jpg")) // aponta
#align(horizon + center, image("assets/fotos/a.jpg")) // aponta
#align(center, figure(image("assets/fotos/a.jpg"), caption: [x])) // aponta
#align(center, box(radius: 6pt, clip: true, image("assets/fotos/a.jpg"))) // aponta
#cols[Texto][#align(center, image("assets/fotos/a.jpg"))] // aponta
#align(center, box(width: 50%, figure(image("assets/fotos/a.jpg"), caption: [x]))) // aponta
#align(center, table(columns: 2)[a][b]) // aponta
#figure(include "figures/graphs/soc.typ")
#pad(x: 25%, figure(image("assets/fotos/a.jpg"), caption: [x]))
#cols[Texto][#figure(image("assets/fotos/a.jpg"), caption: [x])]
#cols[#align(center, box(width: 80%)[Texto])][#figure(image("assets/fotos/a.jpg"))]
#align(center, text(size: 2em)[ok])
// #align(center, image("assets/fotos/comentario.jpg"))

#ending-slide[#align(center, image("assets/meme.svg"))]
"""


def main():
    with tempfile.TemporaryDirectory() as pasta:
        caminho = os.path.join(pasta, "casos.typ")
        with open(caminho, "w", encoding="utf-8") as f:
            f.write(CASOS)
        fonte = v.Fonte(caminho, "casos.typ", "slide")
        ach = v.Achados()
        v.verificar_figura_alinhada(fonte, v.slides_da_fonte(fonte), ach)
    achadas = sorted(int(a["onde"].rsplit(":", 1)[1]) for a in ach.lista if a["codigo"] == "FIGURA_ALINHADA")
    esperadas = [i for i, t in enumerate(CASOS.split("\n"), 1) if "// aponta" in t]
    if achadas != esperadas:
        sys.exit(f"FIGURA_ALINHADA apontou as linhas {achadas}; esperadas {esperadas}")
    print(f"verificador: FIGURA_ALINHADA em {len(esperadas)} linhas, como esperado")


if __name__ == "__main__":
    main()
