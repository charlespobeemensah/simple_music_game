randomise();

image_alpha = 1;

x = room_width / 2;
y = room_height / 2;

separationHeight = 64 * 1.5; // 1.5 * the sprite height
separationWidth = 64 * 2;
activeY = y;
aboveActiveY = activeY + separationHeight;
belowActiveY = activeY - separationHeight;

signs = [oEqualSign, oGreaterThanSign, oLessThanSign];
notes = [oEigthNote, oQuarterNote, oHalfNote, oWholeNote];
noteValues = [0.125, 0.25, 0.5, 1];
questionNumber = 0;
questionChange = false;
level = 1
levelIncremented = false;
levelChanged = false;

notePlacementOffsetX = 64 * 1.5;
notePlacementOffsetY = 64 / 1.5;

leftNoteSlot1_X = (room_width / 2) - separationWidth * 2 - notePlacementOffsetX;
leftNoteSlot2_X = (room_width / 2) - separationWidth - notePlacementOffsetX;
rightNoteSlot1_X = (room_width / 2) + separationWidth;
rightNoteSlot2_X = (room_width / 2) + separationWidth * 2;

leftNoteSlot1_Y = y - notePlacementOffsetY;
leftNoteSlot2_Y = y - notePlacementOffsetY;
rightNoteSlot1_Y = y - notePlacementOffsetY;
rightNoteSlot2_Y = y - notePlacementOffsetY;

leftNoteSlot1Index = 0;
leftNoteSlot2Index = 0;
rightNoteSlot1Index = 0;
rightNoteSlot2Index = 0;

correctAnswer = false;

activeSign = "";

startingSign = irandom_range(0, 2);

aboveStartingSign = 0;

belowStartingSign = 0;

signIndex = 0;

playerScore = 0;
playerScoreIncremented = false;
percentCorrect = 0;

timerMax = 5;
timer = timerMax;
timerDone = false;

timerRectangleWidth = 800;

timerRectangleWidthOffset = 0;

timerRectangleX1 = x - 400;
timerRectangleY1 = y - 350;
timerRectangleX2 = timerRectangleX1 + timerRectangleWidth;
timerRectangleY2 = y - 300;

// Set Above Starting Sign
if (startingSign == 2) {
	aboveStartingSign = 0;
} else {
	aboveStartingSign = startingSign + 1;
}

// Set Below Starting Sign
if (startingSign == 0) {
	belowStartingSign = 2;
} else {
	belowStartingSign = startingSign - 1;
}


// Create Signs
instance_create_layer(x, aboveActiveY, "Instances", signs[aboveStartingSign]);

instance_create_layer(x, activeY, "Instances", signs[startingSign]);

instance_create_layer(x, belowActiveY, "Instances", signs[belowStartingSign]);

