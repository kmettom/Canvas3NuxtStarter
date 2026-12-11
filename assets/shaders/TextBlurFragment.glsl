// Varyings
varying vec2 vUv;

// Uniforms: Common
uniform float uThreshold;
uniform float uAlphaTest;
uniform vec3 uColor;
uniform sampler2D uMap;

varying float vNoise;

// Generic uniforms
uniform float uTime;
uniform float uAniInText;
uniform float uDevicePixelRatio;
uniform vec2 uViewport;
uniform vec2 uMeshSize;
uniform float devicePixelRatio;

uniform sampler2D gradientMap;

// Trail simulation (canvas3Options simulations.trail) - set by Canvas3, declaring them turns the simulation on
// r = trail intensity 0..1 (fades over time), gb = cursor direction there
uniform sampler2D uSimTrail;
uniform vec2 uSimTrailResolution; // drawing buffer, device px - gl_FragCoord / this = screen uv

float DISTANCE_COEF = 0.5;

// trail intensity range that erases the glyphs - below LOW the text is untouched, above HIGH fully erased
// (the brush is 1 at the cursor and fades to 0 at its radius, then the whole trail fades over time,
// so the erased stroke narrows and the text fills back in behind the cursor)
const float TRAIL_ERASE_LOW = 0.45;
const float TRAIL_ERASE_HIGH = 0.8;

float median(float r, float g, float b) {
  return max(min(r, g), min(max(r, g), b));
}

float createOverlay(float activeOverlay) {
  vec2 viewportUv =
    gl_FragCoord.xy / uViewport * uDevicePixelRatio * (1.0 - activeOverlay);
  float progress = smoothstep(
    activeOverlay,
    activeOverlay - 1.0,
    viewportUv.x - vUv.x
  );
  return progress;
}

void main() {
  // cursor trail - 1 = untouched, 0 = erased (kept above 0, it divides the distance below)
  float trail = texture2D(
    uSimTrail,
    gl_FragCoord.xy / max(uSimTrailResolution, vec2(1.0))
  ).r;
  float circleTrail = max(
    1.0 - smoothstep(TRAIL_ERASE_LOW, TRAIL_ERASE_HIGH, trail),
    0.0001
  );

  float overlayOpacity = createOverlay(uAniInText);
  vec2 newUv = vUv;

  vec3 mySample = texture2D(uMap, newUv).rgb;
  vec3 mySampleRGB = mySample.rgb;

  float aniInDistance = mix(0.5, 1.0, uAniInText * overlayOpacity);

  float sigDist =
    median(mySampleRGB.r, mySampleRGB.g, mySampleRGB.b) -
    DISTANCE_COEF / aniInDistance / circleTrail;
  float fill = clamp(sigDist / fwidth(sigDist) + DISTANCE_COEF, 0.0, 1.0);

  float finalAlpha = fill * overlayOpacity * circleTrail;

  gl_FragColor = vec4(uColor, finalAlpha);
  if (finalAlpha < uAlphaTest) discard;
}
