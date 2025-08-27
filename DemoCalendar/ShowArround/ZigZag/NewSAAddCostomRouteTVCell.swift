//
//  NewSAAddCostomRouteTVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 27/05/25.
//

import UIKit

class NewSAAddCostomRouteTVCell: UITableViewCell {
    @IBOutlet weak var lbl_dayNo: UILabel!
    @IBOutlet weak var lbl_dayHours: UILabel!

    @IBOutlet weak var lbl_routeName: UILabel!
    @IBOutlet weak var lbl_routeTime: UILabel!

    @IBOutlet weak var lbl_selectedDate: UILabel!
    @IBOutlet weak var lbl_selectedTime: UILabel!

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightConstraint: NSLayoutConstraint!
    
    var routes: RouteGroup?
    var groupedRoutes: [[IndexedRoute]] = []
    
    var sectionIndex: Int = 0
    var addButtonTapped: (() -> Void)?
    var parentDeleteHandler: ((Int, Int) -> Void)?
    var onTimeSelected: ((Int, Date) -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        tableView.delegate = self
        tableView.dataSource = self
        tableView.isScrollEnabled = false
        tableView.separatorStyle = .none
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
        // Configure the view for the selected state
    }
    func confugerCell(routes: RouteGroup, section: Int){
        if let result = DateFormatterHelper.formatDateAndTime(from: routes.timeAndDate) {
            print("lbldate = \(result.date)") // 26-05-2025
            print("lbltime = \(result.time)")
            lbl_selectedDate.text = result.date
            lbl_selectedTime.text = result.time
        }
        self.routes = routes
        self.sectionIndex = section
        lbl_dayHours.text = routes.routeHrs
        lbl_routeName.text = routes.routeName
        lbl_routeTime.text = routes.routeHrs
        regroupRoutes()
        updateTableViewHeight()
        
    }
    func regroupRoutes() {
        groupedRoutes = stride(from: 0, to: routes!.routes.count, by: 2).map { start in
            let end = min(start + 2, routes!.routes.count)
            return (start..<end).map { IndexedRoute(model: routes!.routes[$0], globalIndex: $0) }
        }
        
        if let last = groupedRoutes.last, last.count == 1 {
            groupedRoutes[groupedRoutes.count - 1].append(IndexedRoute(model: RouteModel(hour: "", label: "add", imageName: ""), globalIndex: -1))
        } else {
            groupedRoutes.append([IndexedRoute(model: RouteModel(hour: "", label: "add", imageName: ""), globalIndex: -1)])
        }
    }
    
    private func updateTableViewHeight() {
        let totalGroups = groupedRoutes.count
        let routeSectionHeight: CGFloat = 120
        let arrowSectionHeight: CGFloat = 100
        tableViewHeightConstraint.constant = (CGFloat(totalGroups) * routeSectionHeight + CGFloat(max(0, totalGroups - 1)) * arrowSectionHeight)
        print(CGFloat(totalGroups) * routeSectionHeight + CGFloat(max(0, totalGroups - 1)) * arrowSectionHeight)
        tableView.reloadData()
        updateSuperviewTableViewHeight()
    }
    
    private func updateSuperviewTableViewHeight() {
        guard let tableView = self.superview(of: UITableView.self),
              let indexPath = tableView.indexPath(for: self),
              let delegate = tableView.delegate as? ShowArroundReviewViewController else {
            return
        }
        print(indexPath)

        delegate.updateCellHeight(at: indexPath)
    }
    @IBAction func addDateAndTimeBtnAction(_ sender: UIButton) {
        let tag = sender.tag // 10 for adult, 11 for child

        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .dateAndTime
        datePicker.preferredDatePickerStyle = .wheels
        
        let alert = UIAlertController(title: tag == 10 ? "Select From Time" : "Select To Time", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .actionSheet)
        alert.view.addSubview(datePicker)
        datePicker.frame = CGRect(x: 15, y: 40, width: alert.view.bounds.width - 30, height: 200)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Select", style: .default, handler: { _ in
            self.onTimeSelected?(self.sectionIndex, datePicker.date)
        }))
        
        if let viewController = self.parentViewController {
            viewController.present(alert, animated: true)
        }
    }
    
}
extension NewSAAddCostomRouteTVCell : UITableViewDelegate, UITableViewDataSource{
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return groupedRoutes.count * 2 - 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1 // All in sections
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return indexPath.section % 2 == 0 ? 120 : 100 // Arrow or empty row
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section % 2 == 0 {
            let index = indexPath.section / 2
            var cell = tableView.dequeueReusableCell(withIdentifier: "RouteRowTVCell") as? RouteRowTVCell
            if cell == nil {
                tableView.register(UINib(nibName: "RouteRowTVCell", bundle: nil), forCellReuseIdentifier: "RouteRowTVCell")
                cell = tableView.dequeueReusableCell(withIdentifier: "RouteRowTVCell") as? RouteRowTVCell
            }
            cell?.isLastRow = (index == groupedRoutes.count - 1)
            cell?.hideRemoveOnFirstCell = (index == 0)
            cell?.routes = groupedRoutes[index]
            cell?.addButtonTapped = { [self] in
                self.addButtonTapped?()
//                let nextRouteNumber = self.routes!.routes.count + 1
//                self.routes!.routes.append(RouteModel(hour: "11:00", label: "Route \(nextRouteNumber)", imageName: "6th_image"))
//                regroupRoutes()
//                self.updateTableViewHeight()
//                self.tableView.reloadData()
            }
            cell?.parentDeleteHandler = { [weak self] globalIndex, _ in
                guard let self = self else { return }
                self.parentDeleteHandler?(self.sectionIndex, globalIndex)

//                let index = self.routes?.routes.firstIndex(where: { $0.label == item.label && $0.hour == item.hour }) else { return }

//                self.routes!.routes.remove(at: globalIndex)
//                self.regroupRoutes()
//                self.tableView.reloadData()
            }
            return cell!
        } else {
            var cell = tableView.dequeueReusableCell(withIdentifier: "RouteArrowTVCell") as? RouteArrowTVCell
            if cell == nil {
                tableView.register(UINib(nibName: "RouteArrowTVCell", bundle: nil), forCellReuseIdentifier: "RouteArrowTVCell")
                cell = tableView.dequeueReusableCell(withIdentifier: "RouteArrowTVCell") as? RouteArrowTVCell
            }
            return cell!
        }
    }
}
