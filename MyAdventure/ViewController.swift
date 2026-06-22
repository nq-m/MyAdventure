import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var storyLabel: UILabel!
    @IBOutlet weak var choice1Button: UIButton!
    @IBOutlet weak var choice2Button: UIButton!
    
    var brain = StoryBrain()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }

    @IBAction func choiceMade(_ sender: UIButton) {
        if sender.currentTitle == "Row Back to Dock" {
            brain.reset()
            updateUI()
            return
        } else if sender.currentTitle == "Retire" {
            storyLabel.text = "Thanks for racing!"
            choice1Button.isHidden = true
            choice2Button.isHidden = true
            return
        }
        
        let userChoice = sender == choice1Button ? 1 : 2
        
        do {
            try brain.nextNode(userChoice: userChoice)
            updateUI()
        } catch StoryError.gameAlreadyOver {
            print("Error: The race is already over.")
        } catch StoryError.invalidChoice {
            print("Error: Invalid steering choice submitted.")
        } catch {
            print("An unexpected regatta error occurred: \(error)")
        }
    }
    
    func updateUI() {
        storyLabel.text = brain.currentStoryText
        choice1Button.setTitle(brain.currentChoice1, for: .normal)
        choice2Button.setTitle(brain.currentChoice2, for: .normal)
    }
}

