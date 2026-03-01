

timer++;

if (timer <= tempo_lento)
{
    if ((timer div 10) mod 2 == 0)
        image_alpha = 1;
    else
        image_alpha = 0.3;
}

else if (timer <= tempo_total)
{
    if ((timer div 3) mod 2 == 0)
        image_alpha = 1;
    else
        image_alpha = 0.6;
}
else
{
    instance_destroy();
}