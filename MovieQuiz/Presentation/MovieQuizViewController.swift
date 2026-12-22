import UIKit

final class MovieQuizViewController: UIViewController {
    // MARK: - IBOutlets
    
    
    @IBOutlet weak private var noButton: UIButton!
    @IBOutlet weak private var yesButton: UIButton!
    @IBOutlet weak private var counterLabel: UILabel!
    @IBOutlet weak private var textLabel: UILabel!
    @IBOutlet weak private var imageView: UIImageView!
    // MARK: - ViewModel
    private  struct QuizStepViewModel {
        let image: UIImage
        let question: String
        let questionNumber: String
    }
    
    private  struct QuizResultsViewModel {
        let title: String
        let text: String
        let buttonText: String
    }
    // MARK: - Private Properties
    private struct QuizQuestion {
        let image: String
        let text: String
        let correctAnswer: Bool
    }
    
    private let questions: [QuizQuestion] = [
        QuizQuestion(image: "The Godfather", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: true),
        QuizQuestion(image: "The Dark Knight", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: true),
        QuizQuestion(image: "Kill Bill", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: true),
        QuizQuestion(image: "The Avengers", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: true),
        QuizQuestion(image: "Deadpool", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: true),
        QuizQuestion(image: "The Green Knight", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: true),
        QuizQuestion(image: "Old", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: false),
        QuizQuestion(image: "The Ice Age Adventures of Buck Wild", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: false),
        QuizQuestion(image: "Tesla", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: false),
        QuizQuestion(image: "Vivarium", text: "Рейтинг этого фильма больше чем 6?", correctAnswer: false)
    ]
    
    private var correctAnswers = 0
    private var currentQuestionIndex = 0
    
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        let currentQuestion = questions[currentQuestionIndex]
        let convertQuestion = convert(model: currentQuestion)
        show(quiz: convertQuestion)
        imageView.layer.cornerRadius = 20
        imageView.layer.masksToBounds = true
    }
    
    // MARK: - IBActions
    
    @IBAction private func yesButtonClicked(_ sender: UIButton) {
        handleAnswer(true)
    }
    
    @IBAction private func noButtonClicked(_ sender: UIButton) {
        handleAnswer(false)
    }
    
    // MARK: - Private Methods
    
    private func convert(model: QuizQuestion) -> QuizStepViewModel {
        let image = UIImage(named: model.image) ?? UIImage()
        
        
        let value = QuizStepViewModel(image: image, question: model.text, questionNumber: "\(currentQuestionIndex + 1)/\(questions.count)")
        return value
    }
    
    private func show(quiz step: QuizStepViewModel) {
        counterLabel.text = step.questionNumber
        imageView.image = step.image
        textLabel.text = step.question
    }
    
    
    private func showAnswerResult(isCorrect:Bool) {
        
        if isCorrect {
            correctAnswers += 1
        }
        imageView.layer.masksToBounds = true
        imageView.layer.borderWidth = 8
        imageView.layer.borderColor = isCorrect ? UIColor.ypGreen.cgColor : UIColor.ypRed.cgColor
        imageView.layer.cornerRadius = 20
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.showNextQuestionOrResults()
        }
        setButtonsEnable(false)
    }
    
    
    private func showNextQuestionOrResults() {
        setButtonsEnable(true)
        if currentQuestionIndex == questions.count - 1 {
            
            let resultText = QuizResultsViewModel(
                title: "Этот раунд закончен",
                text: "Ваш результат \(correctAnswers)/\(questions.count)",
                buttonText: "Сыграть еще раз")
            showResult(quiz: resultText)
        } else {
            currentQuestionIndex += 1
            let currentQuestionNext = questions[currentQuestionIndex]
            show(quiz: convert(model: currentQuestionNext))
            imageView.layer.masksToBounds = true
            imageView.layer.borderWidth = 0
        }
    }
    
    
    private func showResult(quiz result:QuizResultsViewModel) {
        
        let alert = UIAlertController(
            title: result.title,
            message: result.text,
            preferredStyle:.alert)
        let action = UIAlertAction(title: result.buttonText, style: .default) { _ in
            
            self.currentQuestionIndex = 0
            self.correctAnswers = 0
            let currentQuestionNext = self.questions[self.currentQuestionIndex]
            self.show(quiz: self.convert(model: currentQuestionNext))
            self.imageView.layer.masksToBounds = true
            self.imageView.layer.borderWidth = 0
            
        }
        alert.addAction(action)
        self.present(alert, animated: true, completion: nil)
        
    }
    
    private func handleAnswer(_ answer:Bool) {
        let currentQuestion = questions[currentQuestionIndex]
        showAnswerResult(isCorrect: answer == currentQuestion.correctAnswer)
    }
    
    private func setButtonsEnable(_ isEnabled: Bool) {
        yesButton.isEnabled = isEnabled
        noButton.isEnabled = isEnabled
    }
}


