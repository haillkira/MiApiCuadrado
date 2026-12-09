namespace MiApiCuadrado.Services;

public static class McdCalculator
{
    public static long Calcular(int dividendo, int divisor)
    {
        // long permite calcular correctamente el valor absoluto de int.MinValue.
        long a = Math.Abs((long)dividendo);
        long b = Math.Abs((long)divisor);

        while (b != 0)
        {
            long residuo = a % b;
            a = b;
            b = residuo;
        }

        return a;
    }
}
