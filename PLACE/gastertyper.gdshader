shader_type canvas_item;

uniform float glow_intensity : hint_range(0.0, 3.0) = 1.5;
uniform float offset : hint_range(0.0, 8.0) = 2.0;

void fragment() {
    vec4 base = texture(TEXTURE, UV);
    // crude 4-sample blur
    vec2 o = vec2(offset) * SCREEN_PIXEL_SIZE; // for screen-space softness
    vec4 glow = vec4(0.0);
    glow += texture(TEXTURE, UV + vec2(o.x, 0)) * 0.25;
    glow += texture(TEXTURE, UV - vec2(o.x, 0)) * 0.25;
    glow += texture(TEXTURE, UV + vec2(0, o.y)) * 0.25;
    glow += texture(TEXTURE, UV - vec2(0, o.y)) * 0.25;

    glow *= glow_intensity;
    COLOR *= glow + base;
}
