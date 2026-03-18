# Circle-packing

MATLAB implementations of circle-packing algorithms using random sequential addition (RSA).

## Files

| File | Description |
|------|-------------|
| `circle_packing.m` | Pack *N* circles of random radii inside a **circular** container |
| `pack_circles_in_rectangle.m` | Pack *N* circles of random radii inside a **rectangular** container |
| `visualize_packing.m` | Visualise circles packed in a circular container |
| `visualize_packing_rect.m` | Visualise circles packed in a rectangular container |
| `demo.m` | End-to-end demonstration script |

## Quick start

```matlab
% Pack up to 80 circles (radius 0.4–1.8) inside a circle of radius 10
circles = circle_packing(80, 0.4, 1.8, 10);
visualize_packing(circles, 10);

% Pack up to 100 circles (radius 0.3–1.5) inside a 20×12 rectangle
circles_rect = pack_circles_in_rectangle(100, 0.3, 1.5, 20, 12);
visualize_packing_rect(circles_rect, 20, 12);
```

Or simply run `demo.m` to see both examples at once.

## Function signatures

```matlab
circles = circle_packing(num_circles, r_min, r_max, container_radius)
circles = pack_circles_in_rectangle(num_circles, r_min, r_max, width, height)
visualize_packing(circles, container_radius)
visualize_packing_rect(circles, width, height)
```

Each packing function returns an *N*×3 matrix with columns **[x, y, r]**.

## Algorithm

Both packing functions use **random sequential addition**:
1. Draw a random radius *r* ∈ [*r_min*, *r_max*].
2. Draw a random candidate centre inside the container (shrunk by *r* to keep the circle fully inside).
3. Accept the candidate only if it does not overlap any previously placed circle.
4. Repeat until the desired number of circles is placed or the attempt limit is reached.
