enum PAGE {
	Main,
	Game,
	Options,
	Extra
}

enum BT_TYPE {
	Slider
}

////////////
mouse_remember_x = device_mouse_x_to_gui(0);
mouse_remember_y = device_mouse_y_to_gui(0);
mouse_remember_savedistance = 12;

// Button
butt_sep = 64;
butt_padding_x = 20;
butt_padding_y = 0;

// Slider
slider_w = 150;
slider_sap = 24;
/// 

function page_switch(_page)
{
	select_index = 0;
	select_page = _page;
    
    page_anim_button = array_create(array_length(menu[select_page]), 0);
    page_anim_button_y = array_create(array_length(menu[select_page]), 0);
    page_timer = 0;
    ////////////
    var _arrPage = menu[_page];
    page_buttons = [];
    page_sliderOffset = []
    var len = array_length(_arrPage);
    draw_set_font(fnt_menu);
    for (var i = 0; i < len; i++) 
    {
        var _x = 0;
        var _y = butt_sep*i;
        var _w = string_width(_arrPage[i][0]);
        var _h = 48;
        
        if (array_length(_arrPage[i]) > 2) 
        {
            _w += slider_w + slider_sap*2 + string_width("100%");
            page_sliderOffset[i] = _x + string_width(_arrPage[i][0]) + slider_sap;
        }
        
        _x -= _w/2;
        
        page_buttons[i] = [_x, _y, _w, _h]
    }
    menu_x = display_get_gui_width()/2;
    menu_y = display_get_gui_height()/2 - butt_sep*(len-1)/2;
    /// 
}

menu[PAGE.Main] = [
["Играть", function() { page_switch(PAGE.Game) }], 
["Опции", function() { page_switch(PAGE.Options) }], 
["Дополнительно", function() { page_switch(PAGE.Extra) }], 
["Выйти из игры", function() { game_end() }]
]

menu[PAGE.Game] = [
["Продолжить", function() { show_debug_message("Продолжить") }],
["Новая игра", function() { show_debug_message("Новая игра") }],
["Назад", function() { page_switch(PAGE.Main) }]
]

menu[PAGE.Options] = [
["Звук", "opt_sound", BT_TYPE.Slider],
["Музыка", "opt_music", BT_TYPE.Slider],
["Назад", function() { page_switch(PAGE.Main) }]
]

menu[PAGE.Extra] = [
["Показать прогресс", function() { show_debug_message("Показ прогресса") }],
["Авторы", function() { show_debug_message("Открыть титры") }],
["Назад", function() { page_switch(PAGE.Main) }]
]

page_switch(0);


#region Control State Machine
function stControl_mouse()
{
    var _move_vertical = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
    if (_move_vertical != 0) 
    {
        mouse_remember_x = device_mouse_x_to_gui(0);
        mouse_remember_y = device_mouse_y_to_gui(0);
        select_index = 0;
        
        stateControl = stControl_keyboard;
        return;
    }
    
    var ms_x = device_mouse_x_to_gui(0);
    var ms_y = device_mouse_y_to_gui(0);
    var is_hover = false;
    
    var len = array_length(page_buttons)
    for (var i = 0; i < len; i++) 
    {
        var butt_arr = page_buttons[i];
        var _x = butt_arr[0];
        var _y = butt_arr[1];
        var _w = butt_arr[2];
        var _h = butt_arr[3];
        
    	var x1 = menu_x + _x;
    	var y1 = menu_y + _y - _h/2;
    	var x2 = x1 + _w;
    	var y2 = y1 + _h;
        
        if (point_in_rectangle(ms_x, ms_y, x1, y1, x2, y2))
        { 
            var butt_data = menu[select_page][i];
            if (array_length(butt_data) > 2)
            {
                if (device_mouse_check_button(0, mb_left)) 
                {
                    var _value = (ms_x - (x1 + page_sliderOffset[i])) / slider_w;
                    _value = clamp(_value, 0, 1);
                    
                    variable_global_set(butt_data[1], _value)
                }
            } else {
                if (device_mouse_check_button_pressed(0, mb_left))
                {
                    butt_data[1]();
                }
            }
            
            select_index = i;
            is_hover = true;
            break;
        } 
    }
    
    if (!is_hover) { select_index = noone; }
}

function stControl_keyboard()
{
    var ms_x = device_mouse_x_to_gui(0);
    var ms_y = device_mouse_y_to_gui(0);
    if (point_distance(ms_x, ms_y, mouse_remember_x, mouse_remember_y) > mouse_remember_savedistance)
    {
        stateControl = stControl_mouse;
        return;
    }
    
    
    var _move_horizontal = keyboard_check(vk_right) - keyboard_check(vk_left);
    var _move_vertical = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
    var _enter = keyboard_check_pressed(vk_space);
    
    if (select_index != noone)
    {
        var _arrPage = menu[select_page]
        var _arrSelBut = _arrPage[select_index]
        
        select_index += _move_vertical;
        select_index = clamp(select_index, 0, array_length(_arrPage)-1);
        
        if (_enter && array_length(_arrSelBut) == 2) { _arrSelBut[1]() }
        	
        if (_move_horizontal != 0 && array_length(_arrSelBut) > 2)
        {
        	var _value = variable_global_get(_arrSelBut[1])
        	var _resValue = _value+_move_horizontal*0.01;
        	_resValue = clamp(_resValue, 0, 1)
        	
        	variable_global_set(_arrSelBut[1], _resValue)
        }
    }
}

stateControl = stControl_keyboard;
#endregion