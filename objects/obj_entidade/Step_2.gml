// Você pode escrever seu código neste editor

var on_ground = place_meeting(x, y + 1, obj_wall);

repeat(abs(hspd))
{
    if (place_meeting(x + sign(hspd), y, obj_wall))
    {
        if (!place_meeting(x + sign(hspd), y - 1, obj_wall))
        {
            y--;
        }
    }
    else
    {
        if (on_ground && vspd >= 0)
        {
            if (!place_meeting(x + sign(hspd), y + 1, obj_wall))
            {
                y++;
            }
        }
    }

    if (place_meeting(x + sign(hspd), y, obj_wall))
    {
        hspd = 0;
        break;
    }
    else
    {
        x += sign(hspd);
    }
    on_ground = place_meeting(x, y + 1, obj_wall);
}

repeat(abs(vspd))
{
    if (place_meeting(x, y + sign(vspd), obj_wall))
    {
        vspd = 0;
        break;
    }
    else
    {
        y += sign(vspd);
    }
}

