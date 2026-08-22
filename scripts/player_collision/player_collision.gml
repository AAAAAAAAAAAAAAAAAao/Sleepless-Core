function player_collision(){
    var _collision   = false;
    var _entity_list = ds_list_create();
    
    var _tile_collision_horisontal_margin = 12;
    var _tile_collision_vertical_margin   = 4;
    
    //Горизонтальна колізія тайли
    if (hor_speed != 0) {
        var _check_x = x + hor_speed + (sign(hor_speed) * _tile_collision_horisontal_margin);
        
        var _y_top = y - _tile_collision_vertical_margin + 1;
        var _y_bot = y + _tile_collision_vertical_margin - 1;
        
        if (tilemap_get_at_pixel(collision_map, _check_x, _y_top) || 
            tilemap_get_at_pixel(collision_map, _check_x, y) || 
            tilemap_get_at_pixel(collision_map, _check_x, _y_bot)) {
            
            x -= x mod TILE_SIZE;
            if (sign(hor_speed) == 1) {
                x += TILE_SIZE - 1 - _tile_collision_horisontal_margin;
            } else if (sign(hor_speed) == -1) {
                x += _tile_collision_horisontal_margin;
            }
            hor_speed  = 0;
            _collision = true;
        }
    }
    
    //Горизонтальні сутності
    var _entity_count = instance_position_list(x + hor_speed, y, obj_parent_entity, _entity_list, false);
    var _snap_x;
    while (_entity_count > 0){
        var _entity_check = _entity_list[| 0];
        if (_entity_check.entity_collision == true){
            if (_entity_check.entity_colision_script != -1){
                with (_entity_check){ script_execute(entity_colision_script); }
            } else {
                if (sign(hor_speed) == -1) _snap_x = _entity_check.bbox_right + 1;
                else _snap_x = _entity_check.bbox_left - 1;
            
                x               = _snap_x;
                hor_speed       = 0;
                _collision      = true;
                _entity_count   = 0;
            }
        }
        ds_list_delete(_entity_list, 0);
        _entity_count--;
    }
    x += hor_speed;
    ds_list_clear(_entity_list);
    
    //Вертикальні тайли
    if (ver_speed != 0) {
        var _check_y = y + ver_speed + (sign(ver_speed) * _tile_collision_vertical_margin);
        
        var _x_left  = x - _tile_collision_horisontal_margin + 1;
        var _x_right = x + _tile_collision_horisontal_margin - 1;
        
        if (tilemap_get_at_pixel(collision_map, _x_left, _check_y) || 
            tilemap_get_at_pixel(collision_map, x, _check_y) || 
            tilemap_get_at_pixel(collision_map, _x_right, _check_y)) {
            
            y -= y mod TILE_SIZE;
            if (sign(ver_speed) == 1) {
                y += TILE_SIZE - 1 - _tile_collision_vertical_margin;
            } else if (sign(ver_speed) == -1) {
                y += _tile_collision_vertical_margin;
            }
            ver_speed  = 0;
            _collision = true;
        }
    }
    
    //Вертикальні сутності
    var _entity_count_y = instance_position_list(x, y + ver_speed, obj_parent_entity, _entity_list, false);
    var _snap_y;
    while (_entity_count_y > 0){
        var _entity_check = _entity_list[| 0];
        if (_entity_check.entity_collision == true){
            if (_entity_check.entity_colision_script != -1){
                with (_entity_check){ script_execute(entity_colision_script); }
            } else {
                if (sign(ver_speed) == -1) _snap_y = _entity_check.bbox_bottom + 1;
                else _snap_y = _entity_check.bbox_top - 1;
            
                y               = _snap_y;
                ver_speed       = 0;
                _collision      = true;
                _entity_count_y = 0;
            }
        }
        ds_list_delete(_entity_list, 0);
        _entity_count_y--;
    }
    y += ver_speed;
    ds_list_destroy(_entity_list);
    
    return _collision;
}