/// @description Перевіряє, чи є в масиві status_effects вказаний статус (порівнює за .name)
function has_status(_status_array, _status) {
	for (var _i = 0; _i < array_length(_status_array); _i++) {
		if (_status_array[_i].name == _status.name) return true;
	}
	return false;
}