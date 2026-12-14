/// @desc Drawn like the Campaign button, with "New?" above it and "Start here!" below
draw_self();
draw_set_font(fnMenu);
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
draw_text(x, y - 5, scText("title.tutorial"));
draw_text(x, y - 60, scText("title.new"));
draw_text(x, y + 50, scText("title.startHere"));
draw_set_valign(fa_top);
