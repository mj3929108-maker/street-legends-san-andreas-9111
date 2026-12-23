shader_type sky;

uniform vec3 sun_dir = vec3(0.4, 0.35, -0.75);
uniform vec4 cloud_tint : source_color = vec4(0.96, 0.88, 0.78, 1.0);
uniform float density = 0.55;

void sky() {
    float horizon = smoothstep(-0.1, 0.45, EYEDIR.y);
    float cloud_band = sin(EYEDIR.x * 6.0 + TIME * 0.03) * cos(EYEDIR.z * 5.0 - TIME * 0.02);
    float mask = smoothstep(0.15, 0.85, cloud_band * 0.5 + 0.5) * density * horizon;
    vec3 base_sky = mix(vec3(0.14, 0.24, 0.42), vec3(0.55, 0.72, 0.92), horizon);
    COLOR = mix(base_sky, cloud_tint.rgb, mask);
}
