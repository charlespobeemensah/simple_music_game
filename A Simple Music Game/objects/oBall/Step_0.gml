gravitySpeed += 0.15;
fallSpeed = gravitySpeed;

if (y >= roomHeight - spriteHeight) {
	fallSpeed = 0;
	bounceSpeed = bounciness;
}

y += fallSpeed - bounceSpeed;

if (bounceSpeed >= 0) {
	bounceSpeed--;
}

if (bounciness >= 15) {
	bounciness -= 0.15;
} else {
	bounciness = 0;
}
