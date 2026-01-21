import random

radii = []
while len(radii) < 500:
    a = random.randint(0, 50)
    b = random.randint(0, 50)
    if (a, b) != (0, 0):
        radii.append((a, b))

print(radii)
print(len(radii))


items = [f"H{random.randint(1, 4)}_{random.randint(0, 39)}" for _ in range(50)]
selected_adaptrons = "[" + ", ".join(items) + "]"

print(selected_adaptrons)
