npc_list = {
    -- For no weapon leave weapon_model as (weapon_model = "").
    -- For no amination leave anim_dict as (anim_dict = "") and animation as (animation = "").
    -- {Ped Model, Weapon Model, Animation Dictionary, Animation, X Coordinate, Y Coordinate, Z Coordinate, Heading}
    
    
    --location name
    {ped_model = "g_f_y_lost_01", 
    weapon_model = "", 
    anim_dict = "timetable@jimmy@mics3_ig_15@", 
    animation = "mics3_15_base_jimmy", 
    x = 1790.795654,
    y = 3894.698975,
    z = 34.385376,
    h = 14.173228},

    
    {ped_model = "a_m_o_tramp_01", 
    weapon_model = "", 
    anim_dict = "amb@world_human_leaning@male@wall@back@foot_up@idle_a", 
    animation = "idle_a",
    x = -10.193401,
    y = -1219.503296,
    z = 29.515747,
    h = 175.748032},

    
    {ped_model = "g_m_m_armboss_01", 
    weapon_model = "", 
    anim_dict = "amb@world_human_aa_smoke@male@idle_a", 
    animation = "idle_c",
    x = 884.835144,
    y = -953.617554,
    z = 39.204346,
    h = 0},
   

}

--if you change the amount of hints, go manually adjust the random number generator in server.lua
hint_list = {

    "I've heard whispers... snow doesn't always stay still. It moves with the wind.",
    "An old buddy of mine once said 'anything below 230 won't cut it.' Not sure what that means.",
    "I knew this communist once. He always talked about living a 'rural lifestyle.'",
    "If I was a fisherman, I'd obviously live near the ocean. Only makes sense, right?",

}

--[[ move the homeless guy (#2) back here when testing is done
x = -10.193401,
    y = -1219.503296, x
    z = 29.515747,
    h = 175.748032
]]