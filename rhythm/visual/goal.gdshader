shader_type spatial;
render_mode unshaded, blend_add, cull_disabled;

uniform float angle: hint_range(-0.5, 0.5) = 0.;
uniform bool showed = true;

void fragment() {
	float fresnel = 1. - dot(NORMAL, VIEW);
	float diff = UV.x - angle;
	diff = diff > 0.5 ? diff - 1. : diff;
	bool visible = showed && abs(diff) < 0.0625;
	vec3 color1 = visible ? vec3(1., 0., 0.) : vec3(0., 0., 1.);
	vec3 color2 = visible ? vec3(0., 1., 0.) : vec3(1., 0., 0.);
	vec3 color3 = visible ? vec3(0., 0., 1.) : vec3(0., 1., 0.);
	ALBEDO = color1 * fresnel;
	fresnel *= fresnel;
	ALBEDO += color2 * fresnel;
	fresnel *= fresnel;
	ALBEDO += color3 * fresnel;
	ALBEDO *= 1. - exp(-FRAGCOORD.w * 10.);
}