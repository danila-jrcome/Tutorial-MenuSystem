enum PAGE {
	Main,
	Game,
	Options,
	Extra
}

enum BT_TYPE {
	Slider
}

function page_switch(_page)
{
	select_index = 0;
	select_page = _page;
    page_anim_button = array_create(array_length(menu[select_page]), 0);
    page_anim_button_y = array_create(array_length(menu[select_page]), 0);
    page_timer = 0;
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

select_page = 0;
select_index = 0;
page_anim_button = array_create(array_length(menu[select_page]), 0);
page_anim_button_y = array_create(array_length(menu[select_page]), 0);
page_timer = 0;