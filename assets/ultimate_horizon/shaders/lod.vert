#version 400 core

layout(location = 0) in vec3 aPosition;
layout(location = 1) in vec4 aColor;

uniform mat4 uViewProjection;
uniform vec3 uSectionOrigin;
uniform float uVoxelSize;
uniform vec3 uCameraPosition;

out vec4 vertexColor;
out float fogDistance;

void main() {
    vec3 worldPosition = aPosition * uVoxelSize + uSectionOrigin;
    vertexColor = aColor;
    fogDistance = distance(worldPosition, uCameraPosition);
    gl_Position = uViewProjection * vec4(worldPosition, 1.0);
}
