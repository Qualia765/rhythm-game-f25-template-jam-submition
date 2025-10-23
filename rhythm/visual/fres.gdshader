shader_type spatial;
render_mode unshaded, blend_add, cull_disabled;

uniform vec3 color1: source_color = vec3(0., 0., 1.);
uniform vec3 color2: source_color = vec3(1., 0., 0.);
uniform vec3 color3: source_color = vec3(0., 1., 0.);

void fragment() {
	float fresnel = 1. - dot(NORMAL, VIEW);
	ALBEDO = color1 * fresnel;
	fresnel *= fresnel;
	ALBEDO += color2 * fresnel;
	fresnel *= fresnel;
	ALBEDO += color3 * fresnel;
	ALBEDO *= 1. - exp(-FRAGCOORD.w * 10.);
}