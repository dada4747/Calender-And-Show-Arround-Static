//
//  Calendar picker.swift
//  DemoCalendar
//
//  Created by Rahul on 21/02/25.
//

import UIKit
import UIKit
import HorizonCalendar
protocol CalendarViewControllerDelegate: AnyObject {
    func didSelectDate(_ date: Date)
}
class CalendarViewController: UIViewController {
    
    private var fareDict: [Date: String] = [:]
    var selectedDate: Date? // Track selected date
    private var calendarView: CalendarView?
    weak var delegate: CalendarViewControllerDelegate?
    
    var minSelectableDate: Date?
    let fareData = [
        ["TotalFare": "฿ 20", "departure": "2025-02-21"],
        ["TotalFare": "฿ 20", "departure": "2025-02-22"],
        ["TotalFare": "฿ 20", "departure": "2025-02-23"],
        ["TotalFare": "฿ 20", "departure": "2025-02-24"],
        ["TotalFare": "฿ 20", "departure": "2025-02-25"]
    ]
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        loadFareData()
        setupCalendar()
    }
    
    // MARK: - Load Fare Data
    private func loadFareData() {
        
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        for item in fareData {
            if let departureStr = item["departure"],
               let date = dateFormatter.date(from: departureStr),
               let totalFare = item["TotalFare"] {
                fareDict[date] = totalFare
            }
        }
    }
    
    // MARK: - Setup HorizonCalendar
    private func setupCalendar() {
        let calendar = Calendar.current
        let startDate = Date()
        let endDate = calendar.date(byAdding: .month, value: 1, to: startDate)!
        
        let content = CalendarViewContent(
            calendar: calendar,
            visibleDateRange: startDate...endDate,
            monthsLayout: .horizontal(options: HorizontalMonthsLayoutOptions())
        ).dayItemProvider { [weak self] day in
            self?.dayItemProvider(for: day) ?? CalendarItemModel(
                invariantViewProperties: DayView.InvariantViewProperties(width: 40, height: 40),
                viewModel: DayView.ViewModel(day: day.day, fare: nil, isSelected: false, isPastDate: false)
            )
        }
            .dayOfWeekItemProvider { [weak self] month, weekdayIndex in
                
                self?.dayOfWeekItemProvider(for: month! , weekDays: weekdayIndex) ?? CalendarItemModel<DayOfWeekView>(
                    invariantViewProperties: .base,
                    viewModel: DayOfWeekView.ViewModel(
                        dayOfWeekText: .localizedName(of: .symbol),
                        accessibilityLabel: nil
                    )
                )
            }
            .monthHeaderItemProvider { month in
                self.monthHeaderItemProvider(for: month)
            }
        
        let calendarView = CalendarView(initialContent: content)
        calendarView.daySelectionHandler = { [weak self] day in
            self?.didSelectDate(day)
        }
        
        view.addSubview(calendarView)
        calendarView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            calendarView.topAnchor.constraint(equalTo: view.topAnchor),
            calendarView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            calendarView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            calendarView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        self.calendarView = calendarView
    }
    
    // MARK: - Handle Date Selection
    private func didSelectDate(_ day: Day) {
        
        let calendar = Calendar.current
        guard let date = calendar.date(from: day.components),
              let minDate = minSelectableDate,
              date >= minDate else {
            return // Ignore dates before minSelectableDate
        }
        
        selectedDate = date
        print("Selected Date: \(selectedDate!)")
        reloadCalendar()
        delegate?.didSelectDate(date) // Notify delegate
//        dismiss(animated: true) // Clo
    }
    
    // MARK: - Reload Calendar
    private func reloadCalendar() {
        guard let calendarView = self.calendarView else { return }
        let calendar = Calendar.current
        let startDate = Date()
        let endDate = calendar.date(byAdding: .month, value: 1, to: startDate)!
        
        let newContent = CalendarViewContent(
            calendar: calendar,
            visibleDateRange: startDate...endDate,
            monthsLayout: .horizontal(options: HorizontalMonthsLayoutOptions())
        )
            .dayItemProvider { [weak self] day in
                self?.dayItemProvider(for: day) ?? CalendarItemModel(
                    invariantViewProperties: DayView.InvariantViewProperties(width: 40, height: 40),
                    viewModel: DayView.ViewModel(day: day.day, fare: nil, isSelected: false, isPastDate: false)
                )
            }
        
        
            .dayOfWeekItemProvider { [weak self] month, weekdayIndex in
                
                self?.dayOfWeekItemProvider(for: month! , weekDays: weekdayIndex) ?? CalendarItemModel<DayOfWeekView>(
                    invariantViewProperties: .base,
                    viewModel: DayOfWeekView.ViewModel(
                        dayOfWeekText: .localizedName(of: .symbol),
                        accessibilityLabel: nil
                    )
                )
            }
            .monthHeaderItemProvider { month in
                self.monthHeaderItemProvider(for: month)
            }
        
        DispatchQueue.main.async {
            calendarView.setContent(newContent)
        }        // Ensure this line is called after setting content
    }
    
    private func dayItemProvider(for day: Day) -> CalendarItemModel<DayView> {
        let calendar = Calendar.current
        let date = calendar.date(from: day.components)
        let fare = date.flatMap { fareDict[$0] }
        
        let isPastDate = date.map { $0 < Date() } ?? false
        let isBeforeMinDate = date.map { $0 < (minSelectableDate ?? Date()) } ?? false
        let isSelected = date == selectedDate
        let width = ( (calendarView?.frame.size.width ?? 300) / 7) - 6  // 7 days per row, accounting for margins
        let height = width  // Keep square shape
        print(width)
        return CalendarItemModel(
            invariantViewProperties: DayView.InvariantViewProperties(width: width, height: height),
            viewModel: DayView.ViewModel(
                day: day.day,
                fare: fare,
                isSelected: isSelected,
                isPastDate: isPastDate || isBeforeMinDate // Mark non-selectable dates
            )
        )
    }
    private func dayOfWeekItemProvider(for month: Month, weekDays weekdayIndex: Int) -> CalendarItemModel<DayOfWeekView> {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US") // Force locale
        formatter.dateFormat = "EE"
        
        var invariantViewPro = DayOfWeekView.InvariantViewProperties.base
        invariantViewPro.font = UIFont.boldSystemFont(ofSize: 16)
        
        let weekdayText = formatter.shortWeekdaySymbols[weekdayIndex]
        
        return CalendarItemModel<DayOfWeekView>(
            invariantViewProperties: invariantViewPro,
            viewModel: DayOfWeekView.ViewModel(
                dayOfWeekText: weekdayText,
                accessibilityLabel: nil
            )
        )
    }
    
    
    private func monthHeaderItemProvider(for month: Month) -> CalendarItemModel<MonthHeaderView> {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US") // Ensure consistent formatting
        formatter.dateFormat = "MMMM, yyyy" // Example: "February, 2025"
        
        // Convert 'Month' to a Date
        let calendar = Calendar.current
        let components = DateComponents(year: month.year, month: month.month)
        
        guard let firstDate = calendar.date(from: components) else {
            fatalError("Failed to create date from Month")
        }
        
        let monthText = formatter.string(from: firstDate) // Convert to formatted string
        
        return CalendarItemModel<MonthHeaderView>(
            invariantViewProperties: .init(),
            viewModel: MonthHeaderView.ViewModel(monthText: monthText)
        )
    }
}

// MARK: - Custom Day View
final class DayView: UIView, CalendarItemViewRepresentable {
    
    struct InvariantViewProperties: Hashable {
        let width: CGFloat
        let height: CGFloat
    }
    private var widthConstraint: NSLayoutConstraint?
    private var heightConstraint: NSLayoutConstraint?

    struct ViewModel: Equatable {
        let day: Int
        let fare: String?
        let isSelected: Bool
        let isPastDate: Bool
    }
    
    private let dayLabel = UILabel()
    private let fareLabel = UILabel()
    private let containerView = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        containerView.layer.cornerRadius = 4
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = UIColor.gray.cgColor
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.backgroundColor = .white
        
        dayLabel.textAlignment = .center
        dayLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        
        fareLabel.textAlignment = .center
        fareLabel.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        
        let stackView = UIStackView(arrangedSubviews: [dayLabel, fareLabel])
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.spacing = 4
        
        containerView.addSubview(stackView)
        addSubview(containerView)
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
                containerView.centerXAnchor.constraint(equalTo: centerXAnchor),
                containerView.centerYAnchor.constraint(equalTo: centerYAnchor),
                
                stackView.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
                stackView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor)
            ])
        // Dynamic width & height constraints (to be updated later)
        widthConstraint = containerView.widthAnchor.constraint(equalToConstant: 50)
        heightConstraint = containerView.heightAnchor.constraint(equalToConstant: 50)
        widthConstraint?.isActive = true
        heightConstraint?.isActive = true
    }
    
    static func makeView(withInvariantViewProperties invariantViewProperties: InvariantViewProperties) -> DayView {
        let dayView = DayView()
        dayView.updateSize(width: invariantViewProperties.width, height: invariantViewProperties.height)
        return dayView
    }
    func updateSize(width: CGFloat, height: CGFloat) {
        widthConstraint?.constant = width
        heightConstraint?.constant = height
        layoutIfNeeded()
    }
    static func setViewModel(_ viewModel: ViewModel, on view: DayView) {
        view.dayLabel.text = "\(viewModel.day)"
        view.fareLabel.text = viewModel.fare ?? ""
        
        // Reset to default (white background, 1px gray border)
        view.containerView.backgroundColor = .white
        view.containerView.layer.borderColor = UIColor.gray.cgColor
        view.containerView.layer.borderWidth = 1
        if viewModel.isPastDate {
            view.dayLabel.textColor = .lightGray
            view.fareLabel.textColor = .lightGray
            view.isUserInteractionEnabled = false // Disable interaction for past dates
        } else {
            view.dayLabel.textColor = .black
            view.fareLabel.textColor = .red
            view.isUserInteractionEnabled = true
        }
        if viewModel.isSelected {
            // Selected date - blue border & text
            view.containerView.layer.borderColor = UIColor.blue.cgColor
            view.containerView.layer.borderWidth = 2
            view.dayLabel.textColor = .blue
            view.fareLabel.textColor = .blue
        }
    }
}


import UIKit
import HorizonCalendar

final class MonthHeaderView: UIView, CalendarItemViewRepresentable {
    // ✅ Creates and returns an instance of MonthHeaderView
    static func makeView(withInvariantViewProperties invariantViewProperties: InvariantViewProperties) -> MonthHeaderView {
        return MonthHeaderView()
    }
    
    // ✅ Updates the view with the ViewModel data
    static func setViewModel(_ viewModel: ViewModel, on view: MonthHeaderView) {
        view.titleLabel.text = viewModel.monthText
    }
    
    typealias ViewType = MonthHeaderView
    
    struct InvariantViewProperties: Hashable {}
    
    struct ViewModel: Equatable {
        let monthText: String
    }
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        
        addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -5),
            heightAnchor.constraint(equalToConstant: 40) // Ensures enough space
        ])
    }
    
    func setViewModel(_ viewModel: ViewModel) {
        titleLabel.text = viewModel.monthText
    }
}
