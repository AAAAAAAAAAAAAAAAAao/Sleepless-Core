/// @description Єдина база всіх діалогів та реакцій на вибір гравця
/// @param {String} _id Ключ діалогу (формат: "зона_персонаж_етап")
function dialogue_responses(_id) {
	switch (_id) {
		
		#region СИСТЕМНІ ДІЇ
		case "none":
			// Порожня дія: діалогове вікно просто закриється
			break;
			
		case "sys_game_restart":
			game_restart();
			break;
			
		case "sys_game_exit":
			game_end();
			break;
		#endregion
		
		#region ТЕСТОВИЙ ХАБ
		
		case "TEST_sign_ugly":
			new_textbox("This is an ugly test sign.");
			break;
			
		case "TEST_stranger_start":
			//Пошук поточного квесту
			var _quest = global.quest_status[? "TEST_quest"];
			
			//Обробка відповідно статусу квесту
			if (is_undefined(_quest) || _quest == 0) {
				new_textbox(">Bah!\nYou got me interested.", 0, c_lime, [
					"TEST_stranger_more:Tell more",
					"TEST_stranger_kind:Help him",
					"TEST_stranger_rude:Insult him",
					"none:Nah, you're mad"
				]);
			} 
			else if (_quest == 1) new_textbox(">It's about here. Did you find it yet?"); 
			else                  new_textbox(">Thank you again, traveler.");
			
			break;
			
		case "TEST_stranger_more":
			new_textbox(">Oh, damn.");
			break;
			
		case "TEST_stranger_dirty":
			new_textbox(">Dirty.");
			break;
			
		case "TEST_stranger_rude":
			new_textbox(">I will remember your cruelty.");
			break;
			
		case "TEST_stranger_kind":
			new_textbox(">I will remember your kindness.");
			new_textbox(">It's about here.");
			global.quest_status[? "TEST_quest"] = 1;
			break;
		#endregion
		
		default:
			show_debug_message("[DIALOGUE ERROR] Не знайдено ключ: '" + string(_id) + "'");
			break;
	}
}