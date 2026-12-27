/// @description Створює текстове вікно (або чергу вікон) з автоматичним переносом тексту на рядки та сторінки
function new_textbox(_message, _background = 0, _text_color = c_lime, _responses = -1) {
	//Приводимо повідомлення до рядка та нормалізуємо переноси (на випадок "\r\n") (старий текст)
	var _text = string_replace_all(string(_message), "\r\n", "\n");
	
	//Зміні розміру текстового вікна
	var _max_char_per_line  = 42;
	var _max_lines_per_page = 5;
	
	//Спочатку ділимо за "\n", щоб коректно враховувати ручні переноси рядків
	var _paragraphs = string_split(_text, "\n");
	var _lines      = [];
	for (var _p = 0; _p < array_length(_paragraphs); _p++) {
		//Тепер ділио за пробілами. Третій параметр true відкидає порожні елементи (захист від подвійних пробілів)
		var _words        = string_split(_paragraphs[_p], " ", true);
		
		var _current_line = "";
		for (var _w = 0; _w < array_length(_words); _w++) {
			var _word = _words[_w];
			
			//Якщо одне слово довше за ліміт рядка, розбиваємо його частинами без створення порожнього рядка
			while (string_length(_word) > _max_char_per_line) {
				if (_current_line != "") {
					array_push(_lines, _current_line);
					_current_line = "";
				}
				array_push(_lines, string_copy(_word, 1, _max_char_per_line));
				_word = string_delete(_word, 1, _max_char_per_line);
			}
			
			//Формуємо пробний рядок і перевіряємо, чи влізе слово в ліміт символів
			var _test_line = (_current_line == "") ? _word : _current_line + " " + _word;
			if (string_length(_test_line) <= _max_char_per_line) _current_line = _test_line;
			else { 
				array_push(_lines, _current_line);
				_current_line = _word;
			}
		}
		
		//Додаємо останній рядок поточного абзацу. Порожній рядок зберігаємо лише для навмисних відступів усередині тексту (напр. "\n\n").
		if (_current_line != "" || (array_length(_words) == 0 && _p < array_length(_paragraphs) - 1)) array_push(_lines, _current_line);
	}
	
	//Групування рядків у сторінки
	var _pages      = [];
	var _line_count = array_length(_lines);
	for (var _l = 0; _l < _line_count; _l += _max_lines_per_page) {
		var _page_str = "";
		var _end      = min(_l + _max_lines_per_page, _line_count);
		
		//Додаємо "\n" лише між рядками, щоб уникнути зайвого порожнього рядка в кінці сторінки
		for (var _k = _l; _k < _end; _k++) {
			if (_k > _l) _page_str += "\n";
			_page_str += _lines[_k];
		}
		
		//Додаємо в масив
		array_push(_pages, _page_str);
	}
	
	//Якщо текст був порожнім, не створюємо вікна.
	var _page_count = array_length(_pages);
	if (_page_count == 0) exit;
	
	//Повторювані змінні
	var _has_responses = is_array(_responses) && array_length(_responses) > 0;
	
	//Власне створення текстових вікон
	for (var _i = 0; _i < _page_count; _i++) {
		//Перевіряємо наявність obj_text на КОЖНІЙ ітерації. Перше вікно стане obj_text (якщо його немає), а наступні підуть у чергу obj_text_queued
		var _obj          = instance_exists(obj_text) ? obj_text_queued : obj_text;
		var _is_last_page = (_i == _page_count - 1);
		
		with (instance_create_depth(0, 0, -9999, _obj)) {
			
			//Змінні об'єкта
			message    = _pages[_i];
			background = _background;
			text_color = _text_color;
			
			//Запам'ятовуємо інстанс, що викликав діалог (якщо виклик не з коду кімнати/структури)
			origin_instance = instance_exists(other) ? other.id : noone;
			
			//Варіанти відповідей прив'язуємо лише до ОСТАННЬОЇ сторінки діалогу
			if (_has_responses && _is_last_page) {
				responses        = [];
				response_scripts = [];
				
				//Шукаємо опції відповіді
				for (var _j = 0; _j < array_length(_responses); _j++) {
					
					//Повторювані змінні
					var _resp_str        = string(_responses[_j]);
					var _marker_position = string_pos(":", _resp_str);
					
					// Розділяємо рядок формату "id:Текст" на маркер скрипта та текст кнопки
					if (_marker_position > 0) {
						response_scripts[_j] = string_copy(_resp_str, 1, _marker_position - 1);
						responses[_j]        = string_delete(_resp_str, 1, _marker_position);
					} 
					//Безпечний запасний варіант, якщо у відповіді немає ":"
					else {
						response_scripts[_j] = "-1";
						responses[_j]        = _resp_str;
					}
				}
			} 
			//Якщо нема відповідей
			else {
				responses        = [-1];
				response_scripts = [-1];
			}
		}
	}
	
	//Блокування гравця
	with (obj_player) {
		if (state != player_state_locked) {
			last_state = state;
			state      = player_state_locked;
		}
	}
}