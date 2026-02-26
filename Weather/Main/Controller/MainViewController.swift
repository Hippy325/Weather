//
//  MainViewController.swift
//  Weather
//
//  Created by Tigran Garibyan on 20.02.2026.
//

import UIKit
import Combine

final class MainViewController: UIViewController {
    
    // MARK: - UI
    
    private lazy var loadingIndicator: UIActivityIndicatorView = {
        let activityIndicatior = UIActivityIndicatorView()
        activityIndicatior.style = .large
        activityIndicatior.translatesAutoresizingMaskIntoConstraints = false
        activityIndicatior.isHidden = true
        activityIndicatior.color = .blue
        return activityIndicatior
    }()
    private lazy var cityNameLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 26, weight: .bold)
        return label
    }()
    private lazy var tempLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 36, weight: .semibold)
        label.textAlignment = .center
        return label
    }()
    private lazy var tempFeelsLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14)
        return label
    }()
    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14)
        return label
    }()
    private lazy var humidityLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14)
        return label
    }()
    private lazy var windLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 14)
        return label
    }()
    private lazy var scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.alwaysBounceVertical = true
        scrollView.showsVerticalScrollIndicator = false
        scrollView.isScrollEnabled = false
        return scrollView
    }()
    private lazy var currentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 2
        stackView.addArrangedSubview(cityNameLabel)
        stackView.addPadding(vertical: 6)
        stackView.addArrangedSubview(tempLabel)
        stackView.addPadding(vertical: 6)
        stackView.addArrangedSubview(tempFeelsLabel)
        stackView.addArrangedSubview(humidityLabel)
        stackView.addArrangedSubview(windLabel)
        stackView.addArrangedSubview(descriptionLabel)
        return stackView
    }()
    private lazy var daysBackgroundView: UIView = {
        let view = UIView()
        view.addSubviewEqualTo(
            daysTableView,
            top: 8,
            bottom: -8,
            leading: 8,
            trailing: -8
        )
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 16
        view.backgroundColor = .darkGray
        view.isHidden = true
        return view
    }()
    private lazy var hourBackgroundView: UIView = {
        let view = UIView()
        view.addSubviewEqualTo(
            hourCollectionView,
            top: 8,
            bottom: -8,
            leading: 8,
            trailing: -8
        )
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 16
        view.backgroundColor = .darkGray
        view.isHidden = true
        return view
    }()
    private lazy var daysTableView: UITableView = {
        let tableView = IntrisicTableView()
        tableView.dataSource = self
        tableView.register(DayTableViewCell.self, forCellReuseIdentifier: "DayTableViewCell")
        tableView.backgroundColor = .clear
        tableView.separatorColor = .black
        tableView.separatorInset = .init(top: 0, left: 8, bottom: 0, right: 8)
        tableView.isScrollEnabled = false
        return tableView
    }()
    private lazy var hourCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 12
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.dataSource = self
        collectionView.register(HourCollectionViewCell.self, forCellWithReuseIdentifier: "HourCollectionViewCell")
        collectionView.register(AstroCollectionViewCell.self, forCellWithReuseIdentifier: "AstroCollectionViewCell")
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        return collectionView
    }()
    private lazy var restartButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Повторить", for: .normal)
        button.isHidden = true
        button.titleLabel?.font = .systemFont(ofSize: 24, weight: .bold)
        button.backgroundColor = .darkGray
        button.setTitleColor(.white, for: .normal)
        button.setTitleColor(.white.withAlphaComponent(0.6), for: .highlighted)
        button.layer.cornerRadius = 8
        button.addTarget(self, action: #selector(restart), for: .touchUpInside)
        return button
    }()
    
    // MARK: - Private properties
    
    private let viewModel: IMainViewModel
    private var cancellables = Set<AnyCancellable>()
    private var days: [DayWeather] = []
    private var hour: [HourWeather] = []
    
    // MARK: - Init
    
    init(viewModel: IMainViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        bind(viewModel: viewModel)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .gray
        setupUI()
        viewModel.send(.onAppear)
    }
    
    // MARK: - Private methods
    
    private func setupUI() {
        view.addSubview(loadingIndicator)
        view.addSubview(currentStackView)
        view.addSubview(scrollView)
        view.addSubview(restartButton)
        scrollView.addSubview(daysBackgroundView)
        scrollView.addSubview(hourBackgroundView)
        
        NSLayoutConstraint.activate([
            loadingIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            scrollView.topAnchor.constraint(equalTo: currentStackView.bottomAnchor, constant: 24),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            
            currentStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            currentStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            currentStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            hourBackgroundView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            hourBackgroundView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 16),
            hourBackgroundView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -16),
            hourBackgroundView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -32),
            
            daysBackgroundView.topAnchor.constraint(equalTo: hourBackgroundView.bottomAnchor, constant: 24),
            daysBackgroundView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -24),
            daysBackgroundView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 16),
            daysBackgroundView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -16),
            daysBackgroundView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -32),
            
            hourCollectionView.heightAnchor.constraint(equalToConstant: 110),
            
            restartButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            restartButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            restartButton.widthAnchor.constraint(equalToConstant: 180),
            restartButton.heightAnchor.constraint(equalToConstant: 45),
        ])
    }
    
    private func bind(viewModel: IMainViewModel) {
        viewModel.statePublisher
            .removeDuplicates(by: { $0.state == $1.state })
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                self?.render(state: state)
            }
            .store(in: &cancellables)
    }
    
    private func render(state: MainViewModel.State) {
        switch state.state {
        case .initialLoading:
            restartButton.isHidden = true
            loadingIndicator.startAnimating()
            loadingIndicator.isHidden = false
        case .loaded:
            loadingIndicator.stopAnimating()
            loadingIndicator.isHidden = true
            hourBackgroundView.isHidden = false
            daysBackgroundView.isHidden = false
            if let currentWeather = state.currentWeather {
                tempLabel.text = currentWeather.temp
                tempFeelsLabel.text = currentWeather.tempFeels
                descriptionLabel.text = currentWeather.description
                humidityLabel.text = currentWeather.humidity
                windLabel.text = currentWeather.wind
                cityNameLabel.text = state.cityName
            }
            days = state.daysWeather
            hour = state.hourWeather
            daysTableView.reloadData()
            hourCollectionView.reloadData()
        case .requestLocation:
            break
        case .error(let error):
            loadingIndicator.stopAnimating()
            loadingIndicator.isHidden = true
            showErrorAlert(message: error) { [weak self] in
                self?.restartButton.isHidden = false
            }
        }
    }
    
    @objc
    private func restart() {
        viewModel.send(.onRestart)
    }
}

// MARK: - UITableViewDataSource

extension MainViewController: UITableViewDataSource {
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        days.count
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        guard
            let cell = tableView.dequeueReusableCell(
                withIdentifier: "DayTableViewCell",
                for: indexPath
            ) as? DayTableViewCell
        else { return UITableViewCell() }
        cell.configure(
            day: days[indexPath.row],
            isLast: indexPath.row == days.count - 1
        )
        return cell
    }
}

// MARK: - UICollectionViewDataSource

extension MainViewController: UICollectionViewDataSource {
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        return hour.count
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        switch hour[indexPath.row] {
        case .hour(let hour):
            guard
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: "HourCollectionViewCell",
                    for: indexPath
                ) as? HourCollectionViewCell
            else { return UICollectionViewCell() }
            cell.configure(hour: hour)
            return cell
        case .astro(let astro):
            guard
                let cell = collectionView.dequeueReusableCell(
                    withReuseIdentifier: "AstroCollectionViewCell",
                    for: indexPath
                ) as? AstroCollectionViewCell
            else { return UICollectionViewCell() }
            cell.configure(astro: astro)
            return cell
        }
    }
}
