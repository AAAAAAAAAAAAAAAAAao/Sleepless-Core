/// @description Задає параметри тексту. Виклик без аргументів повертає все до стандарту.
/// @param {Asset.GMFont} [_font=-1] Шрифт (-1 — стандартний шрифт GM, або замініть на ваш основний шрифт, напр. fnt_text)
/// @param {Constant.HAlign} [_halign=fa_left] Горизонтальне вирівнювання
/// @param {Constant.VAlign} [_valign=fa_top] Вертикальне вирівнювання
/// @param {Constant.Color} [_color=c_white] Колір малювання
/// @param {Real} [_alpha=1] Прозорість (від 0 до 1)
function draw_set_text(_font = fnt_text, _halign = fa_left, _valign = fa_top, _color = c_white, _alpha = 1) {
	draw_set_font(_font);
	draw_set_halign(_halign);
	draw_set_valign(_valign);
	draw_set_color(_color);
	draw_set_alpha(_alpha);
}
