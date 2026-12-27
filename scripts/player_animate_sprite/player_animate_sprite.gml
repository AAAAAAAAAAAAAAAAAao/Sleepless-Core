function player_animate_sprite() {
	
	//Отримуємо кількість кадрів та напрямок
	var _total_frames = max(1, sprite_get_number(sprite_index) div 4);
	var _dir          = CARRIDAL_DIR mod 4;
	
	//Знаходимо наступний кадр
	var _frame  = clamp(floor(local_frame), 0, _total_frames - 1);
	image_index = _frame + (_dir * _total_frames);
	
	//Додаємо до локального кадру наш кадр
	local_frame += sprite_get_speed(sprite_index) / FRAME_RATE;
	
	//Дивимось, чи анімація закінчена
	if (local_frame >= _total_frames) {
		animation_end = true;
		local_frame   = max(0, local_frame - _total_frames);
	} 
	else animation_end = false;
}