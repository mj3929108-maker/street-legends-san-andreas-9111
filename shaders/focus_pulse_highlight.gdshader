shader_type spatial;
render_mode unshaded, blend_add, depth_test_disabled;

uniform vec4 pulse_color : source_color = vec4(0.15, 0.82, 0.98, 1.0);
uniform vec4 weakpoint_color : source_color = vec4(0.98, 0.62, 0.12, 1.0);
uniform float pulse_speed = 2.6;
uniform float is_weakpoint = 1.0;

void fragment() {
    float fresnel = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 2.5);
    float wave = 0.55 + 0.45 * sin(TIME * pulse_speed + VERTEX.y * 4.0);
    vec3 tint = mix(pulse_color.rgb, weakpoint_color.rgb, is_weakpoint);
    ALBEDO = tint * (0.4 + fresnel * 1.4) * wave;
    ALPHA = clamp(fresnel * 0.85 * wave, 0.08, 0.95);
}
