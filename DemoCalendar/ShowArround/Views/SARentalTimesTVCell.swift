//
//  RentalTimeTVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 23/05/25.
//

import UIKit

class SARentalTimesTVCell: UITableViewCell {
    
    @IBOutlet weak var lbl_vehicleType: UILabel!
    @IBOutlet weak var lbl_fromTime: UILabel!
    @IBOutlet weak var lbl_toTime: UILabel!
    var onTimeSelected: ((Int, Date) -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    
    @IBAction func selectTimeAction(_ sender: UIButton) {
        let tag = sender.tag // 10 for adult, 11 for child
        
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .time
        datePicker.preferredDatePickerStyle = .wheels
        
        let alert = UIAlertController(title: tag == 10 ? "Select From Time" : "Select To Time", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .actionSheet)
        alert.view.addSubview(datePicker)
        datePicker.frame = CGRect(x: 15, y: 40, width: alert.view.bounds.width - 30, height: 200)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Select", style: .default, handler: { _ in
            self.onTimeSelected?(tag, datePicker.date)
        }))
        
        if let viewController = self.parentViewController {
            viewController.present(alert, animated: true)
        }
        
    }
}
extension UIView {
    var parentViewController: UIViewController? {
        var parentResponder: UIResponder? = self
        while let responder = parentResponder {
            if let vc = responder as? UIViewController {
                return vc
            }
            parentResponder = responder.next
        }
        return nil
    }
}
