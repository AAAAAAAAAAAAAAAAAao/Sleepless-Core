//Задаємо шрифт
draw_set_font(fnt_text);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

//Отримужємо довжину повідомлення та те, що треба надрукувати цього кадра
var _message_length = string_length(message);
var _print          = string_copy(message, 1, floor(text_progress));

//Малюємо відповіді
if (array_length(responses) > 0 && responses[0] != -1 && text_progress >= _message_length) {
	
	//Для кожної відповіді
	for (var _i = 0; _i < array_length(responses); _i++) {
		
		//друкуємо її
		_print += "\n" + responses[_i];
		
		//Якщо обрана - позначаємо її
		if (_i == response_selected) _print += " <";
	}
}

//Мінімум 110 px, але якщо текст + відповіді не влазять — рамка підтягнеться вниз
var _box_height = max(110, string_height(_print) + 32);

//Малюємо коробку та текст в ній
draw_sprite_stretched_ext(spr_textBox_bg, background, x1, y1, x2, _box_height, c_white, min(1, lerp_progress * 4));
draw_set_color(text_color);
draw_text(x1 + 20, y1 + 16, _print);

// Повертаємо колір назад на білий, щоб не пофарбувати інший інтерфейс
draw_set_color(c_white);