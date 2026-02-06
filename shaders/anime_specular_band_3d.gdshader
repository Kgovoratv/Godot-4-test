shader_type spatial;
render_mode cull_back, diffuse_lambert, specular_disabled;

uniform vec4 base_color : source_color = vec4(0.82, 0.78, 0.75, 1.0);
uniform vec4 shadow_color : source_color = vec4(0.45, 0.5, 0.7, 1.0);
uniform vec4 specular_band_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float shadow_threshold : hint_range(0.0, 1.0) = 0.45;
uniform float shadow_smoothness : hint_range(0.001, 0.3) = 0.05;
uniform float band_size : hint_range(0.01, 1.0) = 0.22;
uniform float band_softness : hint_range(0.001, 0.3) = 0.06;
uniform float band_shift : hint_range(-1.0, 1.0) = 0.0;

void fragment() {
	ALBEDO = base_color.rgb;
	ALPHA = base_color.a;
}

void light() {
	float ndotl = dot(NORMAL, LIGHT);
	float toon_step = smoothstep(
		shadow_threshold - shadow_smoothness,
		shadow_threshold + shadow_smoothness,
		ndotl
	);
	vec3 toon_color = mix(shadow_color.rgb, base_color.rgb, toon_step);

	vec3 half_vector = normalize(LIGHT + VIEW);
	float ndoth = dot(NORMAL, half_vector) + band_shift;
	float band = smoothstep(
		1.0 - band_size - band_softness,
		1.0 - band_size + band_softness,
		ndoth
	);

	vec3 band_color = specular_band_color.rgb * band;
	DIFFUSE_LIGHT += (toon_color + band_color) * LIGHT_COLOR * ATTENUATION;
}
