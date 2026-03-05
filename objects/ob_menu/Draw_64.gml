draw_set_font(fnt_menu);
draw_set_valign(fa_middle);

var _arrPage = menu[select_page];
for(var i = 0; i < array_length(_arrPage); i++)
{
    draw_set_halign(fa_left);
    draw_set_alpha(page_anim_button_y[i]);
	var _arrBut = _arrPage[i];
    var _text = _arrBut[0];
    var _color = c_white;
    var _animScale = page_anim_button[i];
    var _animScale_y = page_anim_button_y[i];
	
    // Parameters
    var butt_arr = page_buttons[i];
    var butt_x = butt_arr[0];
    var butt_y = butt_arr[1];
    var butt_w = butt_arr[2];
    var butt_h = butt_arr[3];

    var butt_pad_x = butt_padding_x + 24*_animScale;
    var butt_pad_y = butt_padding_y;
    
    var butt_subImage = 0;
    
    // Position
    var _ySap = 64;
    
	var _x = menu_x + butt_x;
	var _y = menu_y + butt_y + 50 * (1-_animScale_y);
    
    // If button is select
    if (i == select_index) 
    {
        _color = c_yellow
        butt_subImage = 1;
    }
    
    
    // Draw
    draw_sprite_stretched(sp_button, butt_subImage, _x-butt_pad_x, _y-butt_h/2 - butt_pad_y, butt_w + butt_pad_x*2, butt_h + butt_pad_y*2);
    draw_set_color(_color);
	if (array_length(_arrBut) > 2)
	{
        var _value = variable_global_get(_arrBut[1]);
        var _sliderX = _x + string_width(_text) + slider_sap;
        var _sliderLine_h = 6;
        
        
        // Draw Slider
		draw_sprite_stretched_ext(sp_sliderLine, 0, _sliderX, _y-_sliderLine_h/2, slider_w, _sliderLine_h, c_gray, _animScale_y);
		draw_sprite_stretched_ext(sp_sliderLine, 0, _sliderX, _y-_sliderLine_h/2, slider_w*_value, _sliderLine_h, _color, _animScale_y);
		
		draw_sprite_ext(sp_slider, butt_subImage, _sliderX + slider_w*_value, _y, 1, 1, 0, _color, _animScale_y);
		
        var _percentX = _x + string_width(_text) + slider_sap*2 + slider_w;
		draw_text(_percentX, _y, $"{round(_value*100)}%")
	}
	

    var _selector_pad = butt_pad_x/2 - 4 + sin(current_time/50)*2;
    draw_sprite_ext(sp_selector, 0, _x-_selector_pad, _y, 1, 1, 0, _color, _animScale*_animScale_y);
    draw_sprite_ext(sp_selector, 0, _x+butt_w+_selector_pad, _y, -1, 1, 0, _color, _animScale*_animScale_y);
    
	draw_text(_x, _y, _text);
}