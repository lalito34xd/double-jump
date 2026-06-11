init()
{
    for(;;)
    {
        level waittill("connected", player);
        player thread double_jump();
    }
}

double_jump()
{
    self endon("disconnect");

    self notifyOnPlayerCommand("jump_button_pressed", "+gostand");

    self.jumps_left = 2;

    self thread reset_pulo_timer();

    for(;;)
    {
        self waittill("jump_button_pressed");

        //  Verifica se tem o perk revive
        if(self HasPerk("specialty_quickrevive"))
        {
            if(self.jumps_left > 0)
            {
                self SetVelocity(self GetVelocity() + (0, 0, 300));
                self.jumps_left--;
            }
        }
    }
}

reset_pulo_timer()
{
    self endon("disconnect");

    for(;;)
    {
        wait 1.8; // time to reset
        self.jumps_left = 2;
    }
}
