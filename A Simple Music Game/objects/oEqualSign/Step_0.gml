if (keyboard_check_pressed(vk_space) && !moving) {
    moving = true;
    moved = false;
    amountMoved = 0;
    moveSpeed = 1;
}

if (moving) {
    var remaining = separationHeight - amountMoved;

    if (remaining <= 0 || moveSpeed >= remaining) {
        // Snap cleanly to exact target height and stop
        y = startingY + separationHeight;
        startingY = y;
        moving = false;
        moved = true;
        moveSpeed = 0;
        amountMoved = 0;
    } else {
        y += moveSpeed;
        amountMoved += moveSpeed;
        moveSpeed++;
    }
}

if (y >= outOfBounds) {
	y = topBounds;
	startingY = y;
}



//if (y < oSignSwitcher.y + yBuffer && y > oSignSwitcher.y - yBuffer) 
if (y == oGame.y) 
{
	activeSign = true;
	oGame.activeSign = mySign;
} else {
	activeSign = false;
}
if (activeSign) {
	opacity = 1;
} else {
	opacity = grayedOut;
}

image_alpha = opacity;