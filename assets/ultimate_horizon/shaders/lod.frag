#version 400 core

in vec4 vertexColor;
in float fogDistance;

uniform vec4 uFogColor;
uniform float uFogStart;
uniform float uFogEnd;

layout(location = 0) out vec4 fragmentColor;

void main() {
    float fogFactor = uFogEnd > uFogStart
            ? smoothstep(uFogStart, uFogEnd, fogDistance)
            : 0.0;
    fragmentColor = mix(vertexColor, uFogColor, fogFactor);
}
