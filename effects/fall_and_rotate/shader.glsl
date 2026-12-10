// Ported from niri fall_and_rotate (original by ItsLemmy, adapted from XansiVA/nirimation)
vec4 animation(vec2 uv) {
  float progress = umbriel_clamped_progress * umbriel_clamped_progress;
  vec2 coords = (uv - vec2(0.5, 1.0)) * umbriel_size;
  coords.y -= progress * 1440.0;
  float random = (umbriel_random_seed.x - 0.5) / 2.0;
  random = sign(random) - random;
  float max_angle = 0.5 * random;
  float angle = progress * max_angle;
  mat2 rotate = mat2(cos(angle), -sin(angle), sin(angle), cos(angle));
  coords = rotate * coords;
  vec2 sample_uv = coords / umbriel_size + vec2(0.5, 1.0);
  if (sample_uv.x < 0.0 || sample_uv.x > 1.0 || sample_uv.y < 0.0 || sample_uv.y > 1.0) {
    return vec4(0.0);
  }
  vec4 color = umbriel_sample(sample_uv);
  return color * (1.0 - progress);
}
