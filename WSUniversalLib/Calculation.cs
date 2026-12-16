using System;

namespace WSUniversalLib
{
    public class Calculation
    {
        public int GetQuantityForOrder(int categoryId, int supplierId, int count, float price, float discount)
        {
            if (count <= 0 || price <= 0 || float.IsNaN(price) || float.IsInfinity(price)
                || float.IsNaN(discount) || discount < 0 || discount > 100)
                return -1;

            decimal coefficient;
            switch (categoryId)
            {
                case 1: coefficient = 1.15m; break;
                case 2: coefficient = 1.4m; break;
                case 3: coefficient = 2.05m; break;
                default: return -1;
            }

            decimal loss;
            switch (supplierId)
            {
                case 1: loss = 0.003m; break;
                case 2: loss = 0.0012m; break;
                default: return -1;
            }

            if (discount == 100) return 0;
            try
            {
                // Промежуточные значения не округляем до целых упаковок.
                decimal netPrice = (decimal)price * (1m - (decimal)discount / 100m);
                decimal result = count * netPrice * coefficient / (1m - loss);
                return (int)Math.Ceiling(result);
            }
            catch (OverflowException)
            {
                return -1;
            }
        }
    }
}
