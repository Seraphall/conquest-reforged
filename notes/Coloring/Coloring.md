var col = c_red; //Or any other color
var hue = colour_get_hue(col);
var sat = colour_get_saturation(col);
var val = colour_get_value(col);
image_blend = make_colour_hsv(hue,sat,val);


You can increase or decrease the values in the hue, sat and var variables like so:

var col = c_red; //Or any other color

var hue = colour_get_hue(col)+hue_increase_amount;
//OR:
var hue = colour_get_hue(col)-hue_decrease_amount;

var sat = colour_get_saturation(col)+sat_increase_amount;
//OR:
var sat = colour_get_saturation(col)-sat_decrease_amount;

var val = colour_get_value(col)+val_increase_amount;
//OR:
var val = colour_get_value(col)-val_decrease_amount;

image_blend = make_colour_hsv(hue,sat,val);