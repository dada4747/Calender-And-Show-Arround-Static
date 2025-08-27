//
//  CalendarPopView.swift
//  Internacia
//
//  Created by Admin on 16/10/22.
//

import UIKit
import HorizonCalendar

// protocol...

class HorizonCalendarPopView: UIView {

    // Outlets...
    @IBOutlet weak var view_JBCalendar: UIView!
    
    
    
    
    private var fareDict: [Date: String] = [:]
    var selectedDate: Date? // Track selected date
    private var calendarView: CalendarView?
    weak var delegate: CalendarViewControllerDelegate?
    
    var minSelectableDate: Date?
    var fareData : [[String: Any]] = []

    
    
    override func draw(_ rect: CGRect) {
        // Drawing code
        
        self.frame = CGRect.init(x: 0, y: 0, width: UIScreen.main.bounds.size.width, height: UIScreen.main.bounds.size.height)
        loadFareData()
        setupCalendar()

        // calendar setup...
    }
    
    // MARK:- ButtonAction
    @IBAction func calendarDateSetClicked(_ sender: UIButton) {
        guard let date = selectedDate else {
            return self.removeFromSuperview()
        }
        delegate?.didSelectDate(selectedDate ?? Date()) // Notify delegate
        self.removeFromSuperview()
    }
    
    @IBAction func calenderHiddenClicked(_ sender: UIButton) {
        self.removeFromSuperview()
    }
    
    // MARK: - Load Fare Data
    private func loadFareData() {
        
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        for item in fareData {
            if let departureStr = item["departure"],
               let date = dateFormatter.date(from: departureStr as! String),
               let totalFare = item["TotalFare"] {
                fareDict[date] = totalFare as? String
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
        )
            .dayAspectRatio(1)
            .interMonthSpacing(24)
            .verticalDayMargin(8)
            .horizontalDayMargin(8)

            
            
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
        
        let calendarView = CalendarView(initialContent: content)
        calendarView.daySelectionHandler = { [weak self] day in
            self?.didSelectDate(day)
        }
        
        view_JBCalendar.backgroundColor = .white
        view_JBCalendar.addSubview(calendarView)
        
        print(view_JBCalendar.frame.size.width)
        calendarView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            calendarView.topAnchor.constraint(equalTo: view_JBCalendar.topAnchor),
            calendarView.leadingAnchor.constraint(equalTo: view_JBCalendar.leadingAnchor),
            calendarView.trailingAnchor.constraint(equalTo: view_JBCalendar.trailingAnchor),
            calendarView.bottomAnchor.constraint(equalTo: view_JBCalendar.bottomAnchor)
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
//        delegate?.didSelectDate(date) // Notify delegate

    }
    
    // MARK: - Reload Calendar
    private func reloadCalendar() {
        guard let calendarView = self.calendarView else { return }
        let calendar = Calendar.current
        let startDate = Date()
        let endDate = calendar.date(byAdding: .month, value: 1, to: startDate)!
        let width = (calendarView.frame.width) / 7 - 6 // 7 days in a week
        let height = width

        let newContent = CalendarViewContent(
            calendar: calendar,
            visibleDateRange: startDate...endDate,
            monthsLayout: .horizontal(options: HorizontalMonthsLayoutOptions())
        )
            .dayAspectRatio(1)
            .interMonthSpacing(24)
            .verticalDayMargin(8)
            .horizontalDayMargin(8)


            .dayItemProvider { [weak self] day in
                self?.dayItemProvider(for: day) ?? CalendarItemModel(
                    invariantViewProperties: DayView.InvariantViewProperties(width: width, height: height ),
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
        let width = (calendarView?.frame.width ?? 300) / 7 - 6 // 7 days in a week
        let height = width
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
