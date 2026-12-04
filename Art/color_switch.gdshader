shader_type canvas_item;

uniform vec4 player_color : source_color;
uniform vec3 original_green = vec3(0.0, 0.6, 0.2);
uniform float tolerance = 0.30;
uniform float dark_threshold = 0.35;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);

    if (distance(tex_color.rgb, original_green) < tolerance) {
        float brightness = dot(tex_color.rgb, vec3(0.299, 0.587, 0.114));

        if (brightness < dark_threshold) {
            COLOR = vec4(player_color.rgb * 0.8, tex_color.a);
        } else {
            COLOR = vec4(player_color.rgb, tex_color.a);
        }
    } else {
        COLOR = tex_color;
    }
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
