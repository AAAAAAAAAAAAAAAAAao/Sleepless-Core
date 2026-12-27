draw_set_text(font, fa_center, fa_middle, c_black, image_alpha);
draw_text(x + 1, y, text);
draw_text(x - 1, y, text);
draw_text(x, y + 1, text);
draw_text(x, y - 1, text);
draw_set_colour(col);
draw_text(x, y, text);
draw_set_text();