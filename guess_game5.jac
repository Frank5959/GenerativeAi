"""A Number Guessing Game"""

import random;

# Base game object
obj Game {
    has attempts: int, won: bool = False;

    def play;
}

# Specific GuessTheNumberGame extending Game
obj GuessTheNumberGame (Game) {
    has correct_number: int = 0;  # placeholder, overwritten later

    def init;
    override def play;
    def process_guess(guess: int);
}

# Entry point
with entry {
    game = GuessTheNumberGame();
    game.play();
}

# Base play method must be overridden
impl Game.play {
    raise NotImplementedError("Subclasses must implement this method.");
}

# Initialization logic
impl GuessTheNumberGame.init {
    self.attempts = 10;
    self.correct_number = random.randint(1, 10);
}


# Main game loop
impl GuessTheNumberGame.play {
    while self.attempts > 0 {
        guess = input("Guess a number between 1 and 10: ");
        if guess.isdigit() {
            self.process_guess(int(guess));
        } else {
            print(" That's not a valid number! Try again.");
        }
    }

    if not self.won {
        print(f" Sorry, you ran out of attempts. The number was {self.correct_number}.");
    }
}

# Guess processing
impl GuessTheNumberGame.process_guess(guess: int) {
    if guess > self.correct_number {
        print(" Too high!");
        self.attempts -= 1;
    } elif guess < self.correct_number {
        print("Too low!");
        self.attempts -= 1;
    } else {
        print(" Congratulations! You guessed correctly.");
        self.won = True;
        self.attempts = 0;
        return;
    }

    if self.attempts > 0 and not self.won {
        print(f" You have {self.attempts} attempts left.");
    }
}
