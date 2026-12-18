USE company;                                  # працюємо з базою company

# ===== ЗАПИТ 1: який товар, у якому чеку, хто купив =====
SELECT                                        # покажи:
    o.orders_id AS 'Orders ID',               # номер замовлення
    p.product_name AS 'Product name',         # назву товару
    p.category AS 'Product category',         # категорію товару
    i.invoice_id AS 'Invoice ID',             # номер чека
    i.transaction_moment AS 'Transaction moment',  # дату й час покупки
    c.last_name AS 'Customer last name',      # прізвище клієнта
    c.first_name AS 'Customer first name'     # ім'я клієнта
FROM orders AS o                              # з таблиці замовлень, коротко o
INNER JOIN product AS p ON o.product_id = p.product_id      # приєднай товари (p), де номер товару однаковий
INNER JOIN invoice AS i ON o.invoice_id = i.invoice_id      # приєднай чеки (i), де номер чека однаковий
INNER JOIN customer AS c ON i.customer_id = c.customer_id   # приєднай клієнтів (c), де номер клієнта однаковий
ORDER BY o.orders_id;                         # відсортуй за номером замовлення


# ===== ЗАПИТ 2: що продав відділ Mercury =====
SELECT                                        # покажи:
    o.orders_id AS 'Orders ID',               # номер замовлення
    p.product_name AS 'Product name',         # назву товару
    p.category AS 'Product category',         # категорію товару
    i.invoice_id AS 'Invoice ID',             # номер чека
    i.transaction_moment AS 'Transaction moment',  # дату й час продажу
    e.last_name AS 'Employee last name',      # прізвище працівника
    e.first_name AS 'Employee first name'     # ім'я працівника
FROM orders AS o                              # з таблиці замовлень (o)
JOIN product AS p ON o.product_id = p.product_id            # приєднай товари за номером товару
JOIN invoice AS i ON o.invoice_id = i.invoice_id            # приєднай чеки за номером чека
JOIN employee AS e ON i.employee_id = e.employee_id         # приєднай працівників: хто продав
JOIN department AS d ON e.department_id = d.department_id   # приєднай відділи: де він працює
WHERE d.department_name = 'Mercury'           # залиш тільки відділ Mercury
  AND i.transaction_moment                    # і тільки ті, де час продажу
      BETWEEN '2023-07-01 00:00:00'           # від 1 липня 2023
      AND '2023-10-01 23:59:59'               # до кінця 1 жовтня 2023
ORDER BY o.orders_id;                         # відсортуй за номером замовлення


# ===== ЗАПИТ 3: усі клієнти й усі чеки =====
SELECT                                        # покажи:
    c.customer_id AS 'Customer ID',           # номер клієнта
    c.last_name AS 'Last Name',               # прізвище
    c.first_name AS 'First Name',             # ім'я
    i.invoice_id AS 'Invoice ID',             # номер чека
    i.transaction_moment AS 'Transaction Moment'   # дату й час
FROM customer AS c                            # з таблиці клієнтів (c)
LEFT JOIN invoice AS i ON c.customer_id = i.customer_id     # приєднай чеки, але залиш УСІХ клієнтів, навіть без чеків

UNION                                         # додай знизу другий список, повтори прибери

SELECT                                        # покажи ті самі стовпці:
    c.customer_id AS 'Customer ID',           # номер клієнта
    c.last_name AS 'Last Name',               # прізвище
    c.first_name AS 'First Name',             # ім'я
    i.invoice_id AS 'Invoice ID',             # номер чека
    i.transaction_moment AS 'Transaction Moment'   # дату й час
FROM customer AS c                            # з таблиці клієнтів (c)
RIGHT JOIN invoice AS i ON c.customer_id = i.customer_id    # приєднай чеки й залиш УСІ чеки, навіть без клієнта
ORDER BY `Invoice ID`;                        # відсортуй усе за номером чека
