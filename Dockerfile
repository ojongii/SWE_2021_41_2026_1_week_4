FROM ubuntu

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
    seen = set()\n\
    while n != 1 and n not in seen:\n\
        seen.add(n)\n\
        total_sum = 0\n\
        while n > 0:\n\
            digit = n % 10\n\
            total_sum += digit ** 2\n\
            n //= 10\n\
        n = total_sum\n\
    if n == 1:\n\
        return True\n\
    else:\n\
        return False\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]
