draw_set_font(fnt_menu)
draw_set_valign(fa_middle)

var _arrPage = menu[select_page];
for(var i = 0; i < array_length(_arrPage); i++)
{
	draw_set_halign(fa_center)
	
	var _arrBut = _arrPage[i];
	
	if (i == select_index) draw_set_color(c_yellow);
	else draw_set_color(c_white)
	
	var _x = display_get_gui_width()/2;
	var _ySap = (string_height("I")-5);
	var _yStart = display_get_gui_height()/2 - _ySap*array_length(_arrPage)/2
	var _y = _yStart+_ySap*i
	
	if (array_length(_arrBut) > 2)
	{
		var _lineLength = 150;
		draw_line(_x, _y, _x + _lineLength, _y)
		
		var _value = variable_global_get(_arrBut[1]);
		draw_circle(_x + _lineLength*_value, _y, 8, false);
		
		draw_set_halign(fa_left)
		draw_text(_x+_lineLength+20, _y, $"{round(_value*100)}%")
		
		
		_x -= 50;
		draw_set_halign(fa_right)
	}
	
	draw_text(_x, _y, _arrBut[0])
}