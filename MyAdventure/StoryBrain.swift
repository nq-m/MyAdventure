import Foundation

struct StoryBrain: StoryEngine {
    private var currentNodeIndex = 0
    private var isGameOver = false
    
    private let story = [
        StoryNode(text: "You are in the stroke seat at the starting line of a major regatta. The starter yells 'Go!'.",
                  choice1: "Start with a high-stroke-rate sprint.",
                  choice2: "Settle immediately into a steady, powerful rhythm.",
                  choice1Destination: 1,
                  choice2Destination: 2),
        
        StoryNode(text: "You take the lead early, but your crew is burning energy fast. You approach a notorious, tight bridge turn.",
                  choice1: "Take the inside curve aggressively.",
                  choice2: "Take the wider, safer route to maintain boat set.",
                  choice1Destination: 3,
                  choice2Destination: 4),
        
        StoryNode(text: "You are in the middle of the pack, conserving energy. A slower crew is blocking the ideal racing line ahead.",
                  choice1: "Yell to pass them on the tight port side.",
                  choice2: "Swing wide to starboard and power past them.",
                  choice1Destination: 5,
                  choice2Destination: 6),
        
        StoryNode(text: "You take the inside curve too aggressively, clip your oar on the bridge arch, and catch a massive crab. You lose the race.", choice1: "Row Back to Dock", choice2: "Retire", choice1Destination: 0, choice2Destination: 0),
        
        StoryNode(text: "The wider route costs you some time, but you maintain the set. You hold off the trailing boats in the final 500m and win your division!", choice1: "Row Back to Dock", choice2: "Retire", choice1Destination: 0, choice2Destination: 0),
        
        StoryNode(text: "The slower crew doesn't yield in time. Your oars clash, breaking your blade. You are forced to abandon the race.", choice1: "Row Back to Dock", choice2: "Retire", choice1Destination: 0, choice2Destination: 0),
        
        StoryNode(text: "Swinging wide requires a massive 'Power 10' from the crew. They respond perfectly, you blast past the slower boat, and secure a first-place finish!", choice1: "Row Back to Dock", choice2: "Retire", choice1Destination: 0, choice2Destination: 0)
    ]
    
    var currentStoryText: String {
        return story[currentNodeIndex].text
    }
    
    var currentChoice1: String {
        return story[currentNodeIndex].choice1
    }
    
    var currentChoice2: String {
        return story[currentNodeIndex].choice2
    }
    
    mutating func nextNode(userChoice: Int) throws {
        guard !isGameOver else {
            throw StoryError.gameAlreadyOver
        }
        
        if userChoice == 1 {
            currentNodeIndex = story[currentNodeIndex].choice1Destination
        } else if userChoice == 2 {
            currentNodeIndex = story[currentNodeIndex].choice2Destination
        } else {
            throw StoryError.invalidChoice
        }
        
        if currentNodeIndex >= 3 {
            isGameOver = true
        }
    }
    
    mutating func reset() {
        currentNodeIndex = 0
        isGameOver = false
    }
}

