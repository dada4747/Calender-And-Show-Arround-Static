//
//  SATravellerListVC.swift
//  DemoCalendar
//
//  Created by Rahul on 27/05/25.
//

import UIKit
struct SATravellerModel {
    
    // static list...
    var title_form: String = ""
//    static var allPassengerArray: [SAPassengerItem] = []
    
    static var adultArray: [SATravellerItem] = []
    static var childArray: [SATravellerItem] = []
    static var infantArray: [SATravellerItem] = []
    
    static var email_id = ""
    static var mobile_no = ""
    static var country_code:[String: String] = [:]
}
struct SATravellerItem {
    
    // variables...
    var gender_value: String?
    var title_value: String?
    var person_type: String = "Adult"
    var isSelected = false
    var title_form: String = ""

    var title_name: String?
    var first_name: String?
    var last_name: String?
    
    var dateOf_birth: String?
    
    init() {
    }
}



class SATravellerListVC: UIViewController, UITextFieldDelegate {
    @IBOutlet weak var lbl_adultCount: UILabel!
    @IBOutlet weak var lbl_childCount: UILabel!
    @IBOutlet weak var lbl_infantCount: UILabel!
    
    @IBOutlet weak var view_header: UIView!
    
    @IBOutlet weak var tbl_adultNames: UITableView!
    @IBOutlet weak var tbl_childNames: UITableView!
    @IBOutlet weak var tbl_infantNames: UITableView!
    @IBOutlet weak var view_childMain: UIView!
    @IBOutlet weak var view_infantMain: UIView!
    
    
    @IBOutlet weak var tf_email: UITextField!
    @IBOutlet weak var tf_isdCode: UITextField!
    @IBOutlet weak var tf_mobileNo: UITextField!
    @IBOutlet weak var txt_promo: UITextField!
    
    @IBOutlet weak var adultMenu_HContraint: NSLayoutConstraint!
    @IBOutlet weak var childMenu_HContraint: NSLayoutConstraint!
    @IBOutlet weak var childMenu_YConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var infrantMenu_YConstraint: NSLayoutConstraint!
    //
    @IBOutlet weak var infantMenu_HContraint: NSLayoutConstraint!
    
    @IBOutlet weak var scrolle_view: UIScrollView!
    
    var adult_count = 0
    var child_count = 0
    var infant_count = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        displayInformationAndDelegates()
        reloadTablesAndFrameAdjust()
        // Do any additional setup after loading the view.
    }
    func displayInformationAndDelegates() {
        
        //        view.backgroundColor = .appColor
        getISOCodeList()
        displayBookingPriceInfo()
        
        // bottom shadow...
        view_header.viewShadow()
        
        // table delegates...
        tbl_adultNames.delegate = self
        tbl_adultNames.dataSource = self
        
        tbl_childNames.delegate = self
        tbl_childNames.dataSource = self
        
        tbl_infantNames.delegate = self
        tbl_infantNames.dataSource = self
        
        tf_mobileNo.delegate = self
        
        // clear selection...
        clearAll_SelectedInfo()
        

        
        let userProfile = UserDefaults.standard.object(forKey: "TMX_User_Profile")
        if userProfile is [String: Any] {
            
            // after login...
            if let email_id = (userProfile as! [String: Any])["email_id"] as? String {
                self.tf_email.text = email_id
            }
            
            if let phone = (userProfile as! [String: Any])["phone"] as? String {
                self.tf_mobileNo.text = phone
            }
        }
        
        

    }
    
    func getISOCodeList() {
        
//        let userProfile = UserDefaults.standard.object(forKey: TMX_User_Profile)
//        
//        if userProfile is [String: Any] {
//            if let code = (userProfile as! [String: Any])["country_code"] as? String {
//                
//                let trimmedCode = code.trimmingCharacters(in: .whitespacesAndNewlines)
//                
//                countryISO_Dict = VKDialCodes.shared.getDialCode(country_code: "\(trimmedCode)")
//                
//            } else {
//            }
//        } else {
//        }
        
        // getting country codes...
//        displayDialCode(dailCode: countryISO_Dict)
        
//        let temp_countries = VKDialCodes.shared.dialCodes_array
//        if temp_countries.count != 0  {
//            countries_array = temp_countries
//        }
    }
    func displayDialCode(dailCode: [String: String]) {
        
        self.tf_isdCode.text = "\(String(describing: dailCode["Country"] ?? "Australia")) (\(String(describing: dailCode["DialCode"] ?? "")))"
    }
    func displayBookingPriceInfo() {
        
       
     

    }
    func clearAll_SelectedInfo() {
        
        // adult count...
        for i in 0 ..< SATravellerModel.adultArray.count {
            SATravellerModel.adultArray[i].isSelected = false
        }
        
        // child count...
        for i in 0 ..< SATravellerModel.childArray.count {
            SATravellerModel.childArray[i].isSelected = false
        }
        
        // infant count...
        for i in 0 ..< SATravellerModel.infantArray.count {
            SATravellerModel.infantArray[i].isSelected = false
        }
    }
    
    func reloadTablesAndFrameAdjust() {
        
        // reload tables...
        tbl_adultNames.reloadData()
        tbl_childNames.reloadData()
        tbl_infantNames.reloadData()
        
        // frames adjust...
        adultMenu_HContraint.constant = CGFloat((SATravellerModel.adultArray.count * 40) + 80)
        
        childMenu_HContraint.constant = 0
        childMenu_YConstraint.constant = 0
        
        infantMenu_HContraint.constant = 0
        infrantMenu_YConstraint.constant = 0
        
        if SARentalTravelModel.childCount >= 1 {
            childMenu_YConstraint.constant = 10
            childMenu_HContraint.constant = CGFloat((SATravellerModel.childArray.count * 40) + 80)
        }
        if SARentalTravelModel.infantCount >= 1 {
            infrantMenu_YConstraint.constant = 10
            infantMenu_HContraint.constant = CGFloat((SATravellerModel.infantArray.count * 40) + 80)
        }
        displayMaxTravellerCounts()
    }
    func displayMaxTravellerCounts() {
        
        // adult count...
        adult_count = 0
        for model in SATravellerModel.adultArray {
            if model.isSelected == true {
                adult_count = adult_count + 1
            }
        }
        
        // child count...
        child_count = 0
        for model in SATravellerModel.childArray {
            if model.isSelected == true {
                child_count = child_count + 1
            }
        }
        
        // infant count...
        infant_count = 0
        for model in SATravellerModel.infantArray {
            if model.isSelected == true {
                infant_count = infant_count + 1
            }
        }
        
        
        //        // selected passenger counts...
        //        lbl_adultCount.text = "AD \(adult_count)/\(SARentalTravelModel.adultCount)"
        //        lbl_childCount.text = "CH \(child_count)/\(SARentalTravelModel.childCount)"
        //        lbl_infantCount.text = "IN \(infant_count)/\(SARentalTravelModel.infantCount)"
        
        //passenger counts...
        lbl_adultCount.text = "\(SARentalTravelModel.adultCount)"
        lbl_childCount.text = "\(SARentalTravelModel.childCount)"
        lbl_infantCount.text = "\(SARentalTravelModel.infantCount)"
        
    }
    func moveToAddTravellerFrom(indexS: Int, editIndex: Int) {
        
        // move to add passenger form...
        let formObj = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SATravellerFormVC") as! SATravellerFormVC
        formObj.delegate = self
        if indexS == 0 {
            formObj.formType = .Adult
        }
        else if indexS == 1  {
            formObj.formType = .Child
        }
        else if indexS == 2 {
            formObj.formType = .Infant
        }
        else {}
        
        // editing...
        if editIndex != -1 {
            formObj.editIndex = editIndex
        }
        self.navigationController?.pushViewController(formObj, animated: true)
    }
    
    @IBAction func addAdultButtonClicked(_ sender: UIButton) {
        moveToAddTravellerFrom(indexS: 0, editIndex: -1)
    }
    
    @IBAction func addChildrenButtonClicked(_ sender: UIButton) {
        moveToAddTravellerFrom(indexS: 1, editIndex: -1)
    }
    
    @IBAction func addInfantButtonClicked(_ sender: UIButton) {
        moveToAddTravellerFrom(indexS: 2, editIndex: -1)
    }
    @IBAction func bookingButtonClicked(_ sender: UIButton) {
        
        self.view.isUserInteractionEnabled = false
        
        // form validations...
        let whitespace = CharacterSet.whitespacesAndNewlines
        var messageStr = ""
        
        // select count based one category...
        var adult_maxCount = 0
        var child_maxCount = 0
        
        adult_maxCount = SARentalTravelModel.adultCount
        child_maxCount = SARentalTravelModel.childCount
        
        
        if (adult_maxCount != adult_count ) {
            messageStr = "Please add all adults"
        }
        else if (child_maxCount != child_count) {
            messageStr = "Please add all children"
        }
        else if (SARentalTravelModel.infantCount != infant_count) {
            messageStr = "Please add all infants"
        }
        else if (tf_email.text?.count == 0 || tf_email.text?.trimmingCharacters(in: whitespace).count == 0) {
            messageStr = "Please enter email id"
        }
        else if !(tf_email.text?.isValidEmailAddress())! {
            messageStr = "Please enter valid email"
        }
        else if (tf_isdCode.text?.count == 0 || tf_isdCode.text?.trimmingCharacters(in: whitespace).count == 0) {
            messageStr = "Please select ISD code"
        }
        else if (tf_mobileNo.text?.count == 0 || tf_mobileNo.text?.trimmingCharacters(in: whitespace).count == 0) {
            messageStr = "Please enter mobile number"
        }else if !((tf_mobileNo.text?.isValidPhone())!) {
            messageStr = "Please enter mobile number"
        }
        //        else if termsBool == false {
        //            messageStr = "Please acccept terms and conditions"
        //        }
        else {
            
        
        }
        
        // validation...
        if messageStr.count != 0 {
            //self.view.makeToast(message: messageStr)
            
            // alert...
            let alertContorller = UIAlertController.init(title: "Alert!", message: messageStr, preferredStyle: .alert)
            let okAction = UIAlertAction.init(title: "Ok", style: .default, handler: { (action:UIAlertAction) in
            })
            alertContorller.addAction(okAction)
            self.present(alertContorller, animated: true, completion: nil)
        }
        else {
            
            // mobile numbers...
//            var mobileNo = String(format: "%@ %@", countryISO_Dict["DialCode"] ?? "+91", tf_mobileNo.text!)

            SATravellerModel.email_id = tf_email.text!
            SATravellerModel.mobile_no = tf_mobileNo.text!
            
            // store old information...
            
print("valide all the details")
        }
        self.view.isUserInteractionEnabled = true
        
    }
}
extension SATravellerListVC : UITableViewDataSource, UITableViewDelegate, passengerCellDelegate {
    
    // MARK: - UITableViewDelegate
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if tableView == tbl_adultNames {
            return SATravellerModel.adultArray.count
        }
        else if tableView == tbl_childNames {
            return SATravellerModel.childArray.count
        }
        else if tableView == tbl_infantNames {
            return SATravellerModel.infantArray.count
        }
        return 0
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 40
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        // cell creation...
        var cell = tableView.dequeueReusableCell(withIdentifier: "PassengerCell") as? PassengerCell
        if cell == nil {
            tableView.register(UINib(nibName: "PassengerCell", bundle: nil), forCellReuseIdentifier: "PassengerCell")
            cell = tableView.dequeueReusableCell(withIdentifier: "PassengerCell") as? PassengerCell
        }
        cell?.delegate = self
        
        
        // display information...
        if tableView == tbl_adultNames {
            cell?.displayPassenger_information(model: SATravellerModel.adultArray[indexPath.row])
        }
        else if tableView == tbl_childNames {
            cell?.displayPassenger_information(model: SATravellerModel.childArray[indexPath.row])
        }
        else if tableView == tbl_infantNames {
            cell?.displayPassenger_information(model: SATravellerModel.infantArray[indexPath.row])
        }
        else {}
        
        
        cell?.selectionStyle = .none
        return cell!
    }
    
    func selectionButton_Action(sender: UIButton, cell: UITableViewCell) {
        
        // getting table...
        var tableView: UITableView?
        if let superView = cell.superview as? UITableView {
            tableView = superView
        }
        print("Table : \(String(describing: tableView))")
        
        
        // main actions...
        let indexPath = tableView? .indexPath(for: cell)
        if tableView == tbl_adultNames {
            
            // getting selection count...
            var adultCount = 0
            for model in SATravellerModel.adultArray {
                if model.isSelected == true {
                    adultCount = adultCount + 1
                }
            }
            
            // max count...
            var adult_MaxCount = 1
            
            adult_MaxCount = SARentalTravelModel.adultCount
            
            //            if comingType == .Flights {
            //                adult_MaxCount = SARentalTravelModel.adultCount
            //            }
            //            else if comingType == .Hotels {
            //                adult_MaxCount = DHTravelModel.adult_count
            //            }
            //            else {}
            
            // adult max count
            if (adultCount >= adult_MaxCount) && SATravellerModel.adultArray[(indexPath?.row)!].isSelected == false {
//                self.view.makeToast(message: "Maximum adult selection \(adult_MaxCount) only")
                return
            }
            
            // replace selection element...
            if SATravellerModel.adultArray[(indexPath?.row)!].isSelected == true {
                SATravellerModel.adultArray[(indexPath?.row)!].isSelected = false
            }
            else {
                SATravellerModel.adultArray[(indexPath?.row)!].isSelected = true
            }
        }
        else if tableView == tbl_childNames {
            
            // getting selection count...
            var childCount = 0
            for model in SATravellerModel.childArray {
                if model.isSelected == true {
                    childCount = childCount + 1
                }
            }
            
            // max count...
            var child_MaxCount = 1
            
            child_MaxCount = SARentalTravelModel.childCount
            
            // child max count
            if (childCount >= child_MaxCount) && SATravellerModel.childArray[(indexPath?.row)!].isSelected == false {
//                self.view.makeToast(message: "Maximum child selection \(child_MaxCount) only")
                return
            }
            
            // replace selection element...
            if SATravellerModel.childArray[(indexPath?.row)!].isSelected == true {
                SATravellerModel.childArray[(indexPath?.row)!].isSelected = false
            }
            else {
                SATravellerModel.childArray[(indexPath?.row)!].isSelected = true
            }
        }
        else if tableView == tbl_infantNames {
            
            // getting selection count...
            var infantCount = 0
            for model in SATravellerModel.infantArray {
                if model.isSelected == true {
                    infantCount = infantCount + 1
                }
            }
            
            // infant max count
            if (infantCount >= SARentalTravelModel.infantCount) && SATravellerModel.infantArray[(indexPath?.row)!].isSelected == false {
//                self.view.makeToast(message: "Maximum infant selection \(SARentalTravelModel.infantCount) only")
                return
            }
            
            // replace selection element...
            if SATravellerModel.infantArray[(indexPath?.row)!].isSelected == true {
                SATravellerModel.infantArray[(indexPath?.row)!].isSelected = false
            }
            else {
                SATravellerModel.infantArray[(indexPath?.row)!].isSelected = true
            }
        }
        else {}
        
        // display selection informations...
        displayMaxTravellerCounts()
        tableView?.reloadData()
    }
    
    func editButton_Action(sender: UIButton, cell: UITableViewCell) {
        
        // getting table...
        var tableView: UITableView?
        if let superView = cell.superview as? UITableView {
            tableView = superView
        }
        print("Table : \(String(describing: tableView))")
        
        
        // main actions...
        let indexPath = tableView? .indexPath(for: cell)
        if tableView == tbl_adultNames {
            moveToAddTravellerFrom(indexS: 0, editIndex: (indexPath?.row)!)
        }
        else if tableView == tbl_childNames {
            moveToAddTravellerFrom(indexS: 1, editIndex: (indexPath?.row)!)
        }
        else if tableView == tbl_infantNames {
            moveToAddTravellerFrom(indexS: 2, editIndex: (indexPath?.row)!)
        }
        else {}
    }
}

extension SATravellerListVC : SATravellerFormDelegate {
    func addOrUpdate_TravellerSending(Reload: Bool) {
        DispatchQueue.main.async {
            self.reloadTablesAndFrameAdjust()
        }
    }
}
