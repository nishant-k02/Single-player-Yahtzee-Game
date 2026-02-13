# MP Report

## Team

- Name: Nishant Khandhar
- AID: A20581012

## Self-Evaluation Checklist

Tick the boxes (i.e., fill them with 'X's) that apply to your submission:

- [x] The app builds without error
- [x] I tested the app in at least one of the following platforms (check all
      that apply):
  - [x] iOS simulator / MacOS
  - [x] Android emulator
  - [x] Google Chrome
- [x] The dice rolling mechanism works correctly
- [x] The scorecard works correctly
- [x] Scores are correctly calculated for all categories
- [x] The game end condition is correctly implemented, and the final score is
      correctly displayed
- [x] The game state is reset when the user dismisses the final score
- [x] The implementation separates layout from data, involving the use of data
      model classes separate from custom widgets

## Summary and Reflection

During this implementation I conditioned my focus on developing a modular structure for game logic alongside user interface development for maintainability. The GameState class handled game state operations while ScoreCard recorded player scoring activities. I used the Consumer widget from the provider package to rebuild the user interface that changes according to state modifications in the game. The overall function of ScoreCard to detect game completion guided my decision to employ its completed property as an ending trigger mechanism. For improved user experience I made sure to disable the roll button after three rolls and show the total score in real-time to the player interface.

The primary development challenge focused on score accuracy together with state management particularly in terms of the straights category during gameplay. The user interface accessibility demanded my attention through disabling the roll button and showing the end game tally.
Creating an interactive UI through Flutter was enjoyable while state updates and component consistency management presented small difficulties in my work. Unfortunately I would have benefited from advance state management knowledge early on to ease development of certain parts of the application.
