# Nicolás Panaino – Automated CVs

Este repo contiene la fuente única de información profesional (en `aggregated_cv_data.json`) y las plantillas RenderCV (`Nicolas_Panaino_CV.yaml` y `Nicolas_Panaino_CV_en.yaml`) que generan las versiones en español e inglés del CV orientado al rol de Líder Técnico.

## Requerimientos

- Python 3.12+
- [RenderCV](https://github.com/rendercv/rendercv) instalado dentro de un entorno virtual (se sugiere `.venv`).
- Tipst y fuentes se instalan automáticamente al ejecutar `pip install "rendercv[full]"`.

## Instalación rápida

```bash
python3 -m venv .venv
. .venv/bin/activate
pip install "rendercv[full]"
```

> Nota: el repo ignora `.venv/`, `CVs/` y `rendercv_output/` para mantenerlo ligero.

## Cómo generar los CVs

1. Activar el entorno virtual.
2. Ejecutar RenderCV para cada idioma:

```bash
. .venv/bin/activate
rendercv render Nicolas_Panaino_CV.yaml -o rendercv_output/es
rendercv render Nicolas_Panaino_CV_en.yaml -o rendercv_output/en
```

Los PDF, PNG, Markdown y HTML quedarán en `rendercv_output/es/` y `rendercv_output/en/` respectivamente.

### Scripts de automatización

- `scripts/setup_env.sh`: crea `.venv`, actualiza `pip` e instala `rendercv[full]`.
- `scripts/render_all.sh [dir_es] [dir_en]`: renderiza ambas versiones (defaults: `rendercv_output/es` y `rendercv_output/en`).
- `scripts/clean_outputs.sh [dir]`: elimina el directorio de artefactos (default: `rendercv_output`).

Ejemplo de flujo completo:

```bash
./scripts/setup_env.sh
./scripts/render_all.sh
# revisar PDFs en rendercv_output/{es,en}
```

## Actualizar contenido

- Editar `aggregated_cv_data.json` para mantener coherencia histórica.
- Sincronizar los YAML (es/en) con los cambios deseados.
- Renderizar nuevamente con los comandos anteriores.

## Limpieza

Para iniciar de cero los artefactos generados:

```bash
rm -rf rendercv_output/
```

Los comandos `rendercv render ...` volverán a crear la estructura.
