//
//  MovieQuizView.swift
//  MovieQuiz
//
//  Created by Alexander  on 03.09.2025.
//

import UIKit

enum State {
    case success
    case failure
    case clear
    
    var color: CGColor {
        switch self {
        case .success:
            return UIColor.systemGreen.cgColor
        case .failure:
            return UIColor.systemRed.cgColor
        case .clear:
            return UIColor.clear.cgColor
        }
    }
}

final class MovieQuizView: UIView {
    
    private let questionTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Вопрос:"
        label.textColor = .ypWhite
        label.font = UIFont(name: "YSDisplay-Medium", size: 20)
        
        return label
    }()
    
    private let counterLabel: UILabel = {
        let label = UILabel()
        label.textColor = .ypWhite
        label.font = UIFont(name: "YSDisplay-Medium", size: 20)
        
        return label
    }()
    
    private let labelStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        
        return stackView
    }()
    
    private let previewImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = .ypWhite
        imageView.layer.cornerRadius = 20
        imageView.layer.cornerCurve = .continuous
        imageView.layer.masksToBounds = true
        imageView.layer.borderWidth = 8
        return imageView
    }()
    
    private let questionLabel: UILabel = {
        let label = UILabel()
        label.textColor = .ypWhite
        label.font = UIFont(name: "YSDisplay-Bold", size: 23)
        label.numberOfLines = 2
        label.textAlignment = .center
        return label
    }()
    
    private lazy var noButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Нет", for: .normal)
        button.setTitleColor(.ypBlack, for: .normal)
        button.backgroundColor = .ypWhite
        button.layer.cornerRadius = 15
        button.layer.cornerCurve = .continuous
        button.titleLabel?.font = UIFont(name: "YSDisplay-Medium", size: 20)
        button.addTarget(self, action: #selector(noButtonClicked), for: .touchUpInside)
        return button
    }()
    
    private lazy var yesButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Да", for: .normal)
        button.setTitleColor(.ypBlack, for: .normal)
        button.backgroundColor = .ypWhite
        button.layer.cornerRadius = 15
        button.layer.cornerCurve = .continuous
        button.titleLabel?.font = UIFont(name: "YSDisplay-Medium", size: 20)
        button.addTarget(self, action: #selector(yesButtonClicked), for: .touchUpInside)
        return button
    }()
    
    private let buttonStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.spacing = 20
        return stackView
    }()
    
    private let mainStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false // ????????????????
        return stackView
    }()
    
    var onNoButtonTap: (() -> Void)?
    var onYesButtonTap: (() -> Void)?
    
    @objc private func noButtonClicked() {
        onNoButtonTap?()
    }
    
    @objc private func yesButtonClicked() {
        onYesButtonTap?()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        addSubviews()
        setupConstraints()
        counterLabel.setContentHuggingPriority(UILayoutPriority(252), for: .horizontal)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setup(quiz step: QuizStepViewModel) {
        counterLabel.text = step.questionNumber
        previewImage.image = step.image
        questionLabel.text = step.question
    }
    
    func configure(state: State) {
        previewImage.layer.borderColor = state.color
    }
}

extension MovieQuizView {
    private func setupView() {
        backgroundColor = .ypBlack
    }
    
    private func addSubviews() {
        [
            questionTitleLabel,
            counterLabel
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            labelStackView.addArrangedSubview($0)
        }
        
        [
            noButton,
            yesButton
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            buttonStackView.addArrangedSubview($0)
        }
        
        [
            labelStackView,
            previewImage,
            questionLabel,
            buttonStackView
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            mainStackView.addArrangedSubview($0)
        }
        
        addSubview(mainStackView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 10),
            mainStackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            mainStackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            mainStackView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
            buttonStackView.heightAnchor.constraint(equalToConstant: 60),
            previewImage.widthAnchor.constraint(equalTo: previewImage.heightAnchor, multiplier: 2.0 / 3.0)
        ])
    }
}
