var _move_horizontal = keyboard_check(vk_right) - keyboard_check(vk_left);
var _move_vertical = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
var _enter = keyboard_check_pressed(vk_space);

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

// Animation
for (var i = 0; i < array_length(page_anim_button); i++) 
{
    if (i == select_index) page_anim_button[i] = lerp(page_anim_button[i], 1, 0.3);
	else                   page_anim_button[i] = lerp(page_anim_button[i], 0, 0.3);
    
    if (page_timer > i*3) page_anim_button_y[i] = lerp(page_anim_button_y[i], 1, 0.3);
}

page_timer++;