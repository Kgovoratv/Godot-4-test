# Godot 4 Anime Shaders

Набор простых аниме-шейдеров для Godot 4:

- `shaders/anime_toon_3d.gdshader` — двухтонный toon с rim light и опциональной ramp-текстурой.
- `shaders/anime_outline_3d.gdshader` — контур через инвертированные нормали (`cull_front`).
- `shaders/anime_specular_band_3d.gdshader` — toon-освещение с полосой блика в стиле аниме.

## Быстрый старт

1. Создай `ShaderMaterial` и подключи нужный `.gdshader`.
2. Для контура сделай второй материал/mesh pass с `anime_outline_3d.gdshader`.
3. Настрой параметры `shadow_threshold`, `rim_strength`, `band_size` под конкретную модель.
