shader_type spatial;
render_mode cull_back, diffuse_lambert, specular_disabled;

uniform vec4 base_color : source_color = vec4(1.0, 0.9, 0.85, 1.0);
uniform vec4 shadow_color : source_color = vec4(0.55, 0.62, 0.9, 1.0);
uniform vec4 rim_color : source_color = vec4(0.9, 0.95, 1.0, 1.0);
uniform sampler2D ramp_texture : source_color;
uniform bool use_ramp_texture = false;
uniform float shadow_threshold : hint_range(0.0, 1.0) = 0.5;
uniform float shadow_smoothness : hint_range(0.001, 0.5) = 0.06;
uniform float rim_strength : hint_range(0.0, 2.0) = 0.7;
uniform float rim_size : hint_range(0.0, 1.0) = 0.35;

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

	if (use_ramp_texture) {
		float u = clamp(ndotl * 0.5 + 0.5, 0.0, 1.0);
		toon_color *= texture(ramp_texture, vec2(u, 0.5)).rgb;
	}

	float rim = pow(1.0 - max(dot(NORMAL, VIEW), 0.0), max(0.001, rim_size * 8.0));
	vec3 rim_light = rim_color.rgb * rim * rim_strength;

	DIFFUSE_LIGHT += toon_color * LIGHT_COLOR * ATTENUATION + rim_light * LIGHT_COLOR * ATTENUATION;
}
