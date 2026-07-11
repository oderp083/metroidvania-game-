// Os recursos de script mudaram para a v2.3.0; veja


function approach(val1, val2, amount)
{
    if (val1 < val2)
    {
        val1 += amount;
        if (val1 > val2) val1 = val2;
    }
    else if (val1 > val2)
    {
        val1 -= amount;
        if (val1 < val2) val1 = val2;
    }

    return val1;
}