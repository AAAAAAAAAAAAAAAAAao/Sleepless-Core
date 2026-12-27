//Зміна лерпу
lerp_progress += (1 - lerp_progress) / 50;

//Знаходимо прогрес малювання тексту
var _message_length = string_length(message);
text_progress = min(text_progress + global.text_speed, _message_length);

//Створюємо ліву та праву границю малювання коробки
x1 = lerp(x1, x1_target, lerp_progress);
x2 = lerp(x2, x2_target, lerp_progress);

//Пошук можливості відповідей
var _has_responses = (array_length(responses) > 0 && responses[0] != -1);

//Перевірка, чи малювання тексту закінчене
var _text_finished = (text_progress >= _message_length);

// Прохід по відповідях (працює лише тоді, коли текст додрукувався і є варіанти)
if (_has_responses && _text_finished) {
	
	//Опрацювання вводу
	var _key_up   = keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"));
	var _key_down = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
	response_selected += (_key_down - _key_up);
	
	//Виділення обраної відповіді
	var _max = array_length(responses) - 1;
	var _min = 0;
	if (response_selected > _max) response_selected = _min;
	if (response_selected < _min) response_selected = _max;
}

//Підтвердження вибору або закривання закінченого тексту
if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter) and _text_finished) {
	
	//Якщо ще є відповіді - шукаємо їх
	if (_has_responses) {
		var _response_id = response_scripts[response_selected];
		
		//Якщо відповідь знайдено і вона валідна - діємо відповідно
		if (!is_undefined(_response_id) && _response_id != -1 && _response_id != "-1") {
			if (instance_exists(origin_instance)) with (origin_instance) dialogue_responses(_response_id);
			else                                                         dialogue_responses(_response_id);
		}
	}
	
	//Знищуємо вікно
	instance_destroy();
	
	//Якщо це не останнє вікно - продовжуємо з новим текстом. Інакше повертаємо гравця у його останній стан
	if (instance_exists(obj_text_queued)) with (obj_text_queued) ticket--;
	else                                  with (obj_player)      state = last_state;
}

// Пропуск анімації друку тексту
if (keyboard_check_pressed(ord("X")) || keyboard_check_pressed(vk_shift)) text_progress = _message_length;