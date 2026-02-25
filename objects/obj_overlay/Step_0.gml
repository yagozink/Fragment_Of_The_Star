if (ativo)
{
    timer -= 1;

    // avança a animação (1 frame por step)
    frame += 1;

    // se acabou o tempo OU acabou a animação
    if (timer <= 0 || frame >= frames_total)
    {
        ativo = 0;
    }
}