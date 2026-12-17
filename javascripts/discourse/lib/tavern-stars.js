// A five-pointed star as SVG polygon points.
function star(cx, cy, radius) {
  const points = [];
  for (let i = 0; i < 10; i++) {
    const angle = -Math.PI / 2 + (i * Math.PI) / 5;
    const r = i % 2 ? radius * 0.42 : radius;
    points.push(
      `${(cx + r * Math.cos(angle)).toFixed(2)},${(cy + r * Math.sin(angle)).toFixed(2)}`
    );
  }
  return points.join(" ");
}

// Thirteen stars in a ring, as an array of polygon point strings.
export function starRing(cx, cy, ringRadius, starRadius) {
  return Array.from({ length: 13 }, (_, i) => {
    const angle = -Math.PI / 2 + (i * 2 * Math.PI) / 13;
    return star(
      cx + ringRadius * Math.cos(angle),
      cy + ringRadius * Math.sin(angle),
      starRadius
    );
  });
}
