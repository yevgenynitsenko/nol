struct Uniforms {
    resolution: vec2<f32>,
    time: f32,
    _pad: f32,
};

@group(0) @binding(0) var<uniform> u: Uniforms;

struct VertexOutput {
    @builtin(position) clip_position: vec4<f32>,
    @location(0) uv: vec2<f32>,
};

@vertex
fn vs_main(@builtin(vertex_index) index: u32) -> VertexOutput {
    var out: VertexOutput;
    let uv = vec2<f32>(f32((index << 1u) & 2u), f32(index & 2u));
    out.uv = uv;
    out.clip_position = vec4<f32>(uv * 2.0 - 1.0, 0.0, 1.0);
    return out;
}

@fragment
fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {
    let aspect = u.resolution.x / u.resolution.y;
    let p = vec2<f32>(in.uv.x * aspect, in.uv.y);
    let t = u.time;
    let cx = 0.5 * aspect;

       let c1 = vec2<f32>(cx + 0.30 * cos(t * 0.45), 0.5 + 0.30 * sin(t * 0.55));
    let c2 = vec2<f32>(cx + 0.35 * cos(t * 0.65 + 2.0), 0.5 + 0.25 * sin(t * 0.35 + 1.0));
    let c3 = vec2<f32>(cx + 0.25 * sin(t * 0.85), 0.5 + 0.30 * cos(t * 0.60));
    let c4 = vec2<f32>(cx + 0.28 * cos(t * 0.50 + 3.0), 0.5 + 0.28 * sin(t * 0.40 + 2.0));
    let c5 = vec2<f32>(cx + 0.33 * sin(t * 0.70 + 1.5), 0.5 + 0.27 * cos(t * 0.45 + 0.5));

    let r2 = 0.020;
    let f1 = r2 / dot(p - c1, p - c1);
    let f2 = r2 / dot(p - c2, p - c2);
    let f3 = r2 / dot(p - c3, p - c3);
    let f4 = r2 / dot(p - c4, p - c4);
    let f5 = r2 / dot(p - c5, p - c5);
    let field = f1 + f2 + f3 + f4 + f5;

    let c = smoothstep(0.9, 1.0, field);
    let bg = vec3<f32>(0.0, in.uv.y * 0.5, in.uv.y * 0.9); 
    let col = mix(bg, vec3<f32>(0.1, 0.8, 0.9), c);
    return vec4<f32>(col, 1.0);
}