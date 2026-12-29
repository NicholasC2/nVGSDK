shader_type spatial;
render_mode unshaded, depth_test_disabled, cull_disabled;

uniform vec4 highlight_color : source_color = vec4(1.0, 0.75, 0.1, 1.0);

void fragment() {
	ALBEDO = highlight_color.rgb;
}
