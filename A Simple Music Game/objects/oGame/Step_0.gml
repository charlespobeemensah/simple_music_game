if (questionNumber == 0) {
	questionNumber = 1;
	questionChange = true;
}


if (questionChange) {
	leftNoteSlot2Index = irandom_range(0, 3);
	rightNoteSlot1Index = irandom_range(0, 3);
	
	instance_create_layer(leftNoteSlot2_X, leftNoteSlot2_Y, "Instances", notes[leftNoteSlot2Index]);
	instance_create_layer(rightNoteSlot1_X, rightNoteSlot1_Y, "Instances", notes[rightNoteSlot1Index]);
	
	// Level 2
	if (level == 2) {
		leftNoteSlot1Index = irandom_range(0, 3);
		rightNoteSlot2Index = irandom_range(0, 3);
	
		instance_create_layer(leftNoteSlot1_X, leftNoteSlot1_Y, "Instances", notes[leftNoteSlot1Index]);
		instance_create_layer(rightNoteSlot2_X, rightNoteSlot2_Y, "Instances", notes[rightNoteSlot2Index]);		
	}
	
	questionChange = false;
}



if (level == 1
	&& ((noteValues[leftNoteSlot2Index] == noteValues[rightNoteSlot1Index]) && activeSign == "equals")
	|| ((noteValues[leftNoteSlot2Index] > noteValues[rightNoteSlot1Index]) && activeSign == "greaterthan" )
	|| ((noteValues[leftNoteSlot2Index] < noteValues[rightNoteSlot1Index]) && activeSign == "lessthan")) {
	correctAnswer = true;	
	// Level 2
} else if (level == 2
	&& ((noteValues[leftNoteSlot1Index] + noteValues[leftNoteSlot2Index] == noteValues[rightNoteSlot1Index] + noteValues[rightNoteSlot2Index]) && activeSign == "equals")
	|| ((noteValues[leftNoteSlot1Index] + noteValues[leftNoteSlot2Index] > noteValues[rightNoteSlot1Index] + noteValues[rightNoteSlot2Index]) && activeSign == "greaterthan" )
	|| ((noteValues[leftNoteSlot1Index] + noteValues[leftNoteSlot2Index] < noteValues[rightNoteSlot1Index] + noteValues[rightNoteSlot2Index]) && activeSign == "lessthan")) {
	correctAnswer = true;	
} else {
	correctAnswer = false;	
}


// Timer
if (!timerDone) {
    timer -= delta_time / 1000000;

    if (timer <= 0) {
        timer = 0;
        timerDone = true;
        
    }
}

timerRectangleWidthOffset = timerRectangleWidth * (1 - (timer / timerMax));

// Answer Graded
if (timerDone && correctAnswer) {
	instance_create_layer(x, y, "Instances2", oCorrectAnswer);
	
	if (!playerScoreIncremented) {
		playerScore++;
		playerScoreIncremented = true;
	}
} else if (timerDone && !correctAnswer) {
	instance_create_layer(x, y, "Instances2", oWrongAnswer);
}

// Start Next Question
if (timerDone) {
	percentCorrect = playerScore / questionNumber;
}

if (timerDone && keyboard_check_pressed(vk_space)) {
	timerDone = false;
	timer = timerMax;
	playerScoreIncremented = false;
	levelIncremented = false;
	questionNumber++;
	if (object_exists(oCorrectAnswer)) {
		instance_destroy(oCorrectAnswer);
	}
	if (object_exists(oWrongAnswer)) {
		instance_destroy(oWrongAnswer);
	}
	questionChange = true;
	instance_destroy(notes[rightNoteSlot1Index]);
	instance_destroy(notes[leftNoteSlot2Index]);
	// Level 2
	if (level == 2) {
		instance_destroy(notes[rightNoteSlot2Index]);
		instance_destroy(notes[leftNoteSlot1Index]);
	}
}

if ((level !=2 &&  questionNumber >= 6 && percentCorrect >= 0.75) && !levelIncremented) {
	level++;
	levelIncremented = true;
	levelChanged = true;
	// timerMax *= 2;
}

// Level 2
if (level == 2 && levelChanged) {
	var lay_id  = layer_get_id("Background");
	var back_id = layer_background_get_id(lay_id);
	layer_background_sprite(back_id, sBackground2);

}
