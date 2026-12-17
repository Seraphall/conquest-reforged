/// Custom tile editor (turn 0): turn this tile into another tile object.
///
/// Replaces instance_change(_obj, false), which GameMaker has deprecated.
/// It makes a new instance of _obj in the same spot and destroys this one.
/// Like instance_change(_obj, false) the new tile keeps this tile's variables
/// and look, and the new object's Create event can't change the game: it
/// still runs (that can't be skipped), but its scRoll calls are rolled back
/// and the copied variables overwrite what it set.
///
/// Returns the new tile. The calling event keeps running on the OLD, destroyed
/// tile, so put the rest of the work inside with (scTileSwap(obX)) { ... }.
function scTileSwap(_obj)
{
	var _rng = variable_global_exists("gameRandomState") ? global.gameRandomState : undefined;
	//Tiles made by code (map select) have no layer (layer = -1): use depth for those
	var _new = layer_exists(layer) ? instance_create_layer(x, y, layer, _obj) : instance_create_depth(x, y, depth, _obj);
	if (!is_undefined(_rng)) { global.gameRandomState = _rng; }

	//Variables (terrain, passable, occupied, facing...) as they were on this tile
	var _names = variable_instance_get_names(id);
	for (var i = 0; i < array_length(_names); i++)
	{
		variable_instance_set(_new, _names[i], variable_instance_get(id, _names[i]));
	}
	//Look
	_new.depth = depth;
	_new.sprite_index = sprite_index;
	_new.image_index = image_index;
	_new.image_speed = image_speed;
	_new.image_xscale = image_xscale;
	_new.image_yscale = image_yscale;
	_new.image_angle = image_angle;
	_new.image_blend = image_blend;
	_new.image_alpha = image_alpha;
	for (var i = 0; i < 12; i++) { _new.alarm[i] = alarm[i]; }

	//GameMaker may run the same click on the new tile in this step, which would
	//change it a second time. scTileSwapLocked() makes it ignore clicks until next step.
	_new.swapLocked = true;
	call_later(1, time_source_units_frames, method({ inst: _new }, function()
	{
		if (instance_exists(inst)) { inst.swapLocked = false; }
	}));

	instance_destroy(id, false); //false = no Destroy event, as with instance_change
	return _new;
}

/// Top of a tile's mouse event: true if this tile was made by scTileSwap this step
function scTileSwapLocked()
{
	return variable_instance_exists(id, "swapLocked") && swapLocked;
}
