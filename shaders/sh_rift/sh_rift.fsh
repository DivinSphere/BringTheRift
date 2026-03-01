varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float shift;
uniform float intensity;

void main()
{
    vec4 base = texture2D(gm_BaseTexture, v_vTexcoord);
    vec3 col = base.rgb;

    // Calculamos o efeito
    vec3 col_distorcida = vec3(
        abs(sin(col.r + shift)),
        abs(sin(col.g + shift)),
        abs(sin(col.b + shift))
    );

    vec3 cor_final = mix(base.rgb, col_distorcida, intensity);

    gl_FragColor = vec4(cor_final, base.a) * v_vColour;
}