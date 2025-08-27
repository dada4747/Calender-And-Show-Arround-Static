//
//  RentalTimePopupVC.swift
//  DemoCalendar
//
//  Created by Rahul on 23/05/25.
//

import UIKit

class SARentalServiceTimePopupVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var view_popup: CardView!
    var selectedCategories: [String] = []
    @IBOutlet weak var heightConstraint: NSLayoutConstraint!
    
    var categoryTimes: [String: (fromDate: Date?, toDate: Date?)] = [:]
    weak var delegate: SARentalServicePopupDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        // heightConstraint.constant = UIScreen.main.bounds.height * 0.5
        
        tableView?.dataSource = self
        tableView?.delegate = self
        tableView.register(UINib(nibName: "SARentalTimesTVCell", bundle: nil), forCellReuseIdentifier: "SARentalTimesTVCell")
        tableView?.reloadData()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        tableView.layoutIfNeeded()
        let tableContentHeight = tableView.contentSize.height + 148
        let maxAllowedHeight = UIScreen.main.bounds.height * 0.9
        heightConstraint.constant = min(tableContentHeight, maxAllowedHeight)
    }
    @IBAction func hidePopup(_ sender: UIButton) {
        
        dismiss(animated: true, completion: nil)
    }
    @IBAction func continueBtnAction(_ sender: Any) {
        let timeFormatter = DateFormatter()
        timeFormatter.dateFormat = "hh:mm a"
        for category in selectedCategories {
            let times = categoryTimes[category]
            print("Category: \(category)")
            print("From Time: \(times?.fromDate != nil ? timeFormatter.string(from: times!.fromDate!) : "None")")
            print("To Time: \(times?.toDate != nil ? timeFormatter.string(from: times!.toDate!) : "None")")
            
           
            
        }
        delegate?.rentalPopupDidFinish()
        self.dismiss(animated: true)

    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return selectedCategories.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "SARentalTimesTVCell", for: indexPath) as? SARentalTimesTVCell else {
            return UITableViewCell()
        }
        
        let timeFormatter = DateFormatter()
        timeFormatter.dateFormat = "hh:mm a"
        
        let category = selectedCategories[indexPath.row]
        cell.lbl_vehicleType.text = category
        if let fromDate = categoryTimes[category]?.fromDate {
            cell.lbl_fromTime.text = timeFormatter.string(from: fromDate)
        } else {
            cell.lbl_fromTime.text = "Select"
        }
        if let toDate = categoryTimes[category]?.toDate {
            cell.lbl_toTime.text = timeFormatter.string(from: toDate)
        } else {
            cell.lbl_toTime.text = "Select"
        }
        
        cell.onTimeSelected = { [weak self] tag, date in
            guard let self = self else { return }
            if tag == 10 {
                self.categoryTimes[category]?.fromDate = date
                cell.lbl_fromTime.text = timeFormatter.string(from: date)
            } else if tag == 11 {
                self.categoryTimes[category]?.toDate = date
                cell.lbl_toTime.text = timeFormatter.string(from: date)
            }
        }
        cell.selectionStyle = .none
        return cell
    }
}
