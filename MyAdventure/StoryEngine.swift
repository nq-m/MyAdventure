import Foundation

enum StoryError: Error {
    case gameAlreadyOver
    case invalidChoice
}

protocol StoryEngine {
    var currentStoryText: String { get }
    var currentChoice1: String { get }
    var currentChoice2: String { get }
    
    mutating func nextNode(userChoice: Int) throws
    mutating func reset()
}
