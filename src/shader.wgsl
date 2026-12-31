struct Uniforms {
    resolution: vec2<f32>,
    time: f32,
    speed: f32,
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
    let t = u.time * u.speed;
    let cx = 0.5 * aspect;

    let c1 = vec2<f32>(cx + 0.50 * cos(t * 0.9), 0.5 + 0.45 * sin(t * 1.1));
    let c2 = vec2<f32>(cx + 0.55 * cos(t * 1.3 + 2.0), 0.5 + 0.40 * sin(t * 0.7 + 1.0));
    let c3 = vec2<f32>(cx + 0.45 * sin(t * 1.7), 0.5 + 0.45 * cos(t * 1.2));

    let r2 = 0.020;
    let f1 = r2 / dot(p - c1, p - c1);
    let f2 = r2 / dot(p - c2, p - c2);
    let f3 = r2 / dot(p - c3, p - c3);
    let field = f1 + f2 + f3;


    let c = smoothstep(0.5, 0.52, field);
    let glow = vec3<f32>(0.9, 0.4 + 0.4 * sin(t), 0.8);
    let col = mix(vec3<f32>(0.03, 0.02, 0.08), glow, c);
    return vec4<f32>(col, 1.0);

}