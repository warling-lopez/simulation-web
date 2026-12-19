# Simulación · Web (Godot 4.7.2)

Versión web (WebGL 2 / renderizador Compatibility) del juego **Simulación**, publicada en [labs.grolow.com/games/simulation](https://labs.grolow.com/games/simulation).

## Archivos divididos para GitHub y Vercel

El paquete `index.pck` original pesa **124,150,464 bytes (~118.4 MB)**, lo que supera el límite de 100 MB por archivo de GitHub y Vercel Hobby.

Por eso se divide en 3 partes exactas de **41,383,488 bytes (~39.5 MiB)** cada una:

- `index.pck.part1`
- `index.pck.part2`
- `index.pck.part3`

`index.html` intercepta la petición a `index.pck` y las transmite en un `ReadableStream` nativo con `Content-Length: 124150464`, de modo que Godot las carga sin modificar el motor ni requerir almacenamiento externo.

**SHA-256 original de `index.pck`:**
```
e0c5526a1c3db00da425bf698a9c79996fa37fd3c03bd64bc9508bc6d5ec01d7
```

## Probar localmente

Godot necesita un servidor HTTP (no funciona abriendo `index.html` con doble clic):

```bash
python3 -m http.server 8800 --bind 127.0.0.1
```

Luego abre `http://127.0.0.1:8800/index.html`.

## Limitaciones conocidas

- Pensado para ordenador (texturas sin compresión ETC2/ASTC).
- En el renderizador web algunos pinos/árboles pueden verse negros (pendiente de corrección).
- Sin el servidor local de IA, los diálogos se muestran en pantalla («Guion sin conexión»).
