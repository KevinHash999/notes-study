require './hand'

##
# ====================================================
# ================ Card game scoring =================
# ====================================================
# - 52 card deck, where suits don't matter
#   - Cards: [A, 2, 3, 4, 5, 6, 7, 8, 9, 10, J, Q, K]
#   - 4 of each card
# - 8 cards per hand
# - Player with lowest score wins
# - Point values as follows:
#   - [2]: -2 points
#   - [J]: 0 points
#   - [K]: 0 points
#   - [Q]: 13 points
#   - [Q, Q]: 26 points
#   - [Q, Q, Q]: -13 points
#   - [Q, Q, Q, Q]: -52 points
#   - All other cards are considered "standard" and are worth their face value, with A = 1:
#     - [A]: 1 point
#     - [3]: 3 points
#     - [4]: 4 points
#     - ...
#     - [10]: 10 points
#   - Pairs of "standard" cards cancel each other out and are worth 0 points:
#     - [A, A]: 0 points
#     - [3, 3]: 0 points
#     - [4, 4]: 0 points
#     - [10, 10]: 0 points
#
# Example: ['A', '2', '2', '4', '7', '7', 'J', 'Q']
# - A is worth 1 point
# - The 2s combine to be worth -4 points
# - 4 is worth 4 points
# - The 7s cancel out and are worth 0 points
# - J is worth 0 points
# - Q is worth 13 points
#
# 1 - 4 + 4 + 0 + 0 + 13 = 14 total points

class ScoreBoard
	POINTS={
		'A' => 1,
		'2' => -2,
		'J' => 0,
		'K' => 0,
		'Q' => 13

	}
	def initialize(hand)
		@hand = hand
	end

	def score

	end
end
describe Hand do
  describe '#score' do
    it 'assigns face value to standard cards' do
      hand = Hand.new(['3', '4', '5', '6', '7', '8', '9', '10'])
      expect(hand.score).to eq(52)
    end
  end
end
