//
//  RentalServicePopupVC.swift
//  DemoCalendar
//
//  Created by Rahul on 20/05/25.
//

import UIKit
struct SARentalTravelModel {
    static var adultCount: Int = 1
    static var childCount: Int = 0
    static var infantCount: Int = 0
}
// Protocol to notify the presenting VC about selection
@objc protocol SARentalServicePopupDelegate: AnyObject {
    func rentalPopupDidFinish()
    @objc optional func rentalPopupWithNo()
}

class SAAddRentalServicePopupVC: UIViewController {
    
    @IBOutlet weak var view_msg: UIView!
    @IBOutlet weak var view_form: UIView!
    
    @IBOutlet weak var btn_no: UIButton!
    @IBOutlet weak var btn_continue: UIButton!
    @IBOutlet weak var lbl_title: UILabel!
    @IBOutlet weak var view_travallerPop: UIView!
    @IBOutlet weak var lbl_adultCount: UILabel!
    @IBOutlet weak var lbl_childCount: UILabel!
    @IBOutlet weak var lbl_infantCount: UILabel!
    @IBOutlet weak var lbl_adult: UILabel!
    @IBOutlet weak var lbl_child: UILabel!
    @IBOutlet weak var lbl_infant: UILabel!
    
    @IBOutlet weak var view_popup: CardView!
    @IBOutlet weak var bottomtravellerConstraint: NSLayoutConstraint!
    @IBOutlet weak var view_popupCHeight: CardView!
    
    
    private var isInFormMode = false
    
    var adultCount: Int = 1
    var childCount: Int = 0
    var infantCount: Int = 0
    
    weak var delegate: SARentalServicePopupDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupInitialState()
        setupPopUpViews()
        updateTravellerInfo()
        
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        let subviewBottomY = view_popup.frame.origin.y + view_popup.frame.height
        let viewBottomY = view.frame.height
        let distanceFromBottom = viewBottomY - subviewBottomY
        
        print("Distance from bottom: \(distanceFromBottom)")
        
        // Update the bottom constraint of view_travallerPop to match the gap
        let maxAllowedHeight = UIScreen.main.bounds.height * 0.7


        bottomtravellerConstraint.constant = distanceFromBottom
        view.layoutIfNeeded()
    }
    
    
    private func setupInitialState() {
        view_msg.isHidden = false
        view_form.isHidden = true
        btn_continue.setTitle("Yes, Continue", for: .normal)
        btn_no.setTitle("No", for: .normal)
        lbl_title.text  = ""
    }
    
    func setupPopUpViews(){
        // Remove other subviews with specific tags
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let keyWindow = windowScene.windows.first(where: { $0.isKeyWindow }) {
            
            for view in keyWindow.subviews where [103].contains(view.tag) {
                view.removeFromSuperview()
            }
            
            
            // Flight Traveller Pop-up
            self.view_travallerPop.isHidden = true
            self.view_travallerPop.tag = 103
            self.view_travallerPop.frame = self.view.frame
            keyWindow.addSubview(self.view_travallerPop)
            
        }
    }
    @IBAction func hideMainPopup(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    @IBAction func noTapped(_ sender: UIButton) {
        delegate?.rentalPopupWithNo?()
        self.dismiss(animated: true)
    }
    @IBAction func travellersClicked(_ sender: Any) {
        adultCount = SARentalTravelModel.adultCount
        childCount = SARentalTravelModel.childCount
        infantCount = SARentalTravelModel.infantCount
        
        updateTravellerInfo()
        self.view_travallerPop.isHidden = false
        let subviewBottomY = view_popup.frame.origin.y + view_popup.frame.height
        let viewBottomY = view.frame.height
        let distanceFromBottom = viewBottomY - subviewBottomY
        bottomtravellerConstraint.constant = distanceFromBottom
        view.layoutIfNeeded()
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let keyWindow = windowScene.windows.first(where: { $0.isKeyWindow }) {
            keyWindow.bringSubviewToFront(self.view_travallerPop)
        }
    }
    @IBAction func travellersOkClicked(_ sender: Any) {
        
        updateTravellerInfo()
        view_travallerPop.isHidden = true
    }
    
    @IBAction func hideTravellerPopClicked(_ sender: Any) {
        
        view_travallerPop.isHidden = true
    }
    @IBAction func setUpTravellerCount(_ sender: UIButton) {
        switch sender.tag {
        case 10: // Decrease Adult
            if adultCount > 1 {
                adultCount -= 1
                if adultCount < infantCount {
                    infantCount = 0
                }
            }
        case 11: // Increase Adult
            if adultCount + childCount < 9 {
                adultCount += 1
            } else {
                // self.view.makeToast(message: "Max 9 passengers (Adult + child) allowed")
            }
        case 20: // Decrease Child
            if childCount > 0 {
                childCount -= 1
            }
        case 21: // Increase Child
            if adultCount + childCount < 9 {
                childCount += 1
            } else {
                // self.view.makeToast(message: "Max 9 passengers (Adult + child) allowed")
            }
        case 30: // Decrease Infant
            if infantCount > 0 {
                infantCount -= 1
            }
        case 31: // Increase Infant
            if infantCount < adultCount {
                infantCount += 1
            }
        default:
            break
        }
        
        lbl_adultCount.text = "\(adultCount)"
        lbl_childCount.text = "\(childCount)"
        lbl_infantCount.text = "\(infantCount)"
    }
    func updateTravellerInfo() {
        
        SARentalTravelModel.adultCount = adultCount
        SARentalTravelModel.childCount = childCount
        SARentalTravelModel.infantCount = infantCount
        
        lbl_adult.text = "\(adultCount) AD"
        lbl_child.text = "\(childCount) CH"
        lbl_infant.text = "\(infantCount) IN"
    }
    @IBAction func continueTapped(_ sender: UIButton) {
        if !isInFormMode {
            // Transition to form
            isInFormMode = true
            view_msg.isHidden = true
            view_form.isHidden = false
            btn_no.setTitle("Skip", for: .normal)
            btn_continue.setTitle("Continue", for: .normal)
            lbl_title.text  = "Enter Number of Travellers"
        } else {
            // Send confirm event back
            
            delegate?.rentalPopupDidFinish()
            self.dismiss(animated: true)
        }
    }
}
