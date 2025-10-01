draw_set_font(fnt_menu);
draw_set_valign(fa_middle);
draw_set_halign(fa_left);

var _arrPage = menu[select_page];
for(var i = 0; i < array_length(_arrPage); i++)
{
    draw_set_alpha(page_anim_button_y[i])
	var _arrBut = _arrPage[i];
    var _text = _arrBut[0];
    var _sp_index = 0;
    var _color = c_white;
    var _anim_value = page_anim_button[i]
    var _anim_value_y = page_anim_button_y[i]
	
    // Parameters
    var _but_pad_x = 24 + 24*_anim_value;
    var _but_pad_y = 8;
    var _width = string_width(_text);
    var _height = 48 - _but_pad_y*2;
    
    // Slider
    var slider_width = 150;
    var slider_sap = 24;
    if (array_length(_arrBut) > 2) _width += slider_width + slider_sap*2 + string_width("100%");
    
    // Position
    var _xStart = display_get_gui_width()/2;
	var _x = _xStart - _width/2;
	var _ySap = 26;
	var _yStart = display_get_gui_height()/2 - (_height+_ySap)*array_length(_arrPage)/2 + _ySap;
	var _y = _yStart+(_height+_ySap)*i + (50 - 50*_anim_value_y);
    
    // If button is select
    if (i == select_index) 
    {
        _color = c_yellow
        _sp_index = 1;
    }
    
    
    // Draw
    draw_sprite_stretched(sp_button, _sp_index, _x-_but_pad_x, _y-_height/2 - _but_pad_y, _width + _but_pad_x*2, _height + _but_pad_y*2);
    
    draw_set_color(_color);
	if (array_length(_arrBut) > 2)
	{
        var _value = variable_global_get(_arrBut[1]);
        var _xx = _x + string_width(_text) + slider_sap;
        
        
        // Draw Slider
		draw_sprite_stretched_ext(sp_sliderLine, 0, _xx, _y-3, slider_width, 6, c_gray, 1);
		draw_sprite_stretched_ext(sp_sliderLine, 0, _xx, _y-3, slider_width*_value, 6, _color, 1);
		
		draw_sprite_ext(sp_slider, _sp_index, _xx + slider_width*_value, _y, 1, 1, 0, _color, 1);
		
		draw_text(_xx+slider_width+slider_sap, _y, $"{round(_value*100)}%")
	}
	

    var _selector_x = -4 + _but_pad_x/2 + sin(current_time/50)*2;
    draw_sprite_ext(sp_selector, 0, _x-_selector_x, _y, 1, 1, 0, _color, _anim_value);
    draw_sprite_ext(sp_selector, 0, _x+_width+_selector_x, _y, -1, 1, 0, _color, _anim_value);
    
	draw_text(_x, _y, _text);
}