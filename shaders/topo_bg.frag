#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uTime;
uniform vec3 uBgColor;
uniform vec3 uLineColor;

out vec4 fragColor;

float hash(vec2 p) {
return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

float noise(vec2 p) {
vec2 i = floor(p);
vec2 f = fract(p);
vec2 u = f * f * (3.0 - 2.0 * f);
return mix(
        mix(hash(i + vec2(0.0, 0.0)), hash(i + vec2(1.0, 0.0)), u.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x),
        u.y
);
}

float fbm(vec2 p) {
float v = 0.0;
float a = 0.5;
mat2 rot = mat2(0.87758, 0.47942, -0.47942, 0.87758);
for (int i = 0; i < 4; i++) {
v += a * noise(p);
p = rot * p * 2.0 + vec2(100.0);
a *= 0.5;
}
return v;
}

float getHeight(vec2 uv, float t) {
vec2 q = vec2(
        fbm(uv * 2.2 + vec2(t, -t * 0.5)),
        fbm(uv * 2.2 + vec2(5.2, 1.3))
);
return fbm(uv * 2.5 + 1.8 * q + vec2(-t * 0.3, t * 0.2));
}

void main() {
    vec2 fragCoord = FlutterFragCoord().xy;
    vec2 uv = fragCoord / uSize.y;
    float t = uTime * 0.012;

    float levels = 14.0;
    float eps = 1.0 / uSize.y;

    float h = getHeight(uv, t) * levels;
    float hx = getHeight(uv + vec2(eps, 0.0), t) * levels;
    float hy = getHeight(uv + vec2(0.0, eps), t) * levels;

    float grad = length(vec2(hx - h, hy - h));
    float dist = abs(fract(h - 0.5) - 0.5) / max(grad, 0.001);
    float line = 1.0 - smoothstep(0.0, 1.35, dist);

    float centerDist = abs((fragCoord.x / uSize.x) - 0.5) * 2.0;
    float sideMask = smoothstep(0.15, 0.95, centerDist) * 0.7 + 0.15;

    float vFade = smoothstep(1.0, 0.2, fragCoord.y / uSize.y);

    float alpha = line * 0.14 * sideMask * vFade;
    vec3 finalColor = mix(uBgColor, uLineColor, alpha);

    fragColor = vec4(finalColor, 1.0);
}
