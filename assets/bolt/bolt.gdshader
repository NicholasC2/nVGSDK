shader_type spatial;

uniform vec4 clean_albedo : source_color = vec4(0.514, 0.514, 0.514, 1.0);
uniform sampler2D rust_albedo : source_color;

uniform sampler2D clean_normal : hint_normal;
uniform sampler2D rust_normal : hint_normal;

uniform float blend_amount : hint_range(0.0, 1.0) = 0.5;

void fragment() {
	float blend = blend_amount;

	vec3 clean_n = texture(clean_normal, UV).rgb;
	vec3 rust_n = texture(rust_normal, UV).rgb;
	
	SPECULAR = 1.0;
	
	ROUGHNESS = blend;

	NORMAL_MAP = mix(clean_n, rust_n, blend);

	ALBEDO = mix(
		clean_albedo.rgb,
		texture(rust_albedo, UV).rgb,
		blend
	);
}
