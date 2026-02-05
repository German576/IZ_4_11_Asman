program HeronSqrt;

var
  a, x, eps: real;
  y_prev, y_curr: real;
  n: integer;
  diff_sq: real;

begin
  writeln('Введите a (начальное приближение, >0):');
  readln(a);
  writeln('Введите x (число, корень из которого ищем, >0):');
  readln(x);
  writeln('Введите точность eps (0 < eps << 1):');
  readln(eps);

  if (a <= 0) or (x <= 0) or (eps <= 0) then
  begin
    writeln('Ошибка: все входные значения должны быть положительными.');
    halt;
  end;

  // Инициализация: y0 = a
  y_prev := a;
  n := 0;

  // Если уже выполнено условие для n=0? (но n=0 — нет y_{-1}, поэтому начинаем с i=1)
  // Согласно условию задачи: ищем первый член y_n, для которого |y_n^2 - y_{n-1}^2| < eps.

  repeat
    inc(n);
    // Вычисляем y_n по формуле Герона
    y_curr := 0.5 * (y_prev + x / y_prev);

    // Проверяем условие: |y_n^2 - y_{n-1}^2| < eps
    diff_sq := abs(y_curr * y_curr - y_prev * y_prev);

    // Переходим к следующей итерации
    y_prev := y_curr;

  until diff_sq < eps;

  writeln('Найдено n = ', n);
  writeln('y_n = ', y_curr:0:10);
  writeln('y_n^2 = ', y_curr * y_curr:0:10);
  writeln('|y_n^2 - y_{n-1}^2| = ', diff_sq:0:10);
  writeln('Точность достигнута.');

  readln;
end.



