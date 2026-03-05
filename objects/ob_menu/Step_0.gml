stateControl();

// Animation
for (var i = 0; i < array_length(page_anim_button); i++) 
{
    if (i == select_index) page_anim_button[i] = lerp(page_anim_button[i], 1, 0.3);
	else                   page_anim_button[i] = lerp(page_anim_button[i], 0, 0.3);
    
    if (page_timer > i*3) page_anim_button_y[i] = lerp(page_anim_button_y[i], 1, 0.3);
}

page_timer++;