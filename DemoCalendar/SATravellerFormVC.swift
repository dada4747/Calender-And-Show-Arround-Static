//
//  SATravellerFormVC.swift
//  DemoCalendar
//
//  Created by Rahul on 27/05/25.
//

import UIKit
protocol SATravellerFormDelegate: class {
    func addOrUpdate_TravellerSending(Reload: Bool)
}

class SATravellerFormVC: UIViewController, UITextFieldDelegate {
    @IBOutlet weak var mainTitle_lbl: UILabel!
    @IBOutlet weak var view_header: UIView!

    @IBOutlet weak var titlesMain_View: UIView!

    @IBOutlet weak var firstName_TF: UITextField!
    @IBOutlet weak var lastName_TF: UITextField!
    @IBOutlet weak var DOB_TF: UITextField!
    
    @IBOutlet weak var btn_save: UIButton!
    @IBOutlet weak var btn_delete: UIButton!
    var defaultColor = UIColor.blue

    var title_value = "1"
    var gender_value = "1"
    
    var title_name = "Mr"

    
    weak var delegate : SATravellerFormDelegate?
    var travellerModel: SATravellerItem?

    enum PFormType {
        case Adult
        case Child
        case Infant
    }
    
    var formType = PFormType.Adult
    var editIndex = -1

    override func viewDidLoad() {
        super.viewDidLoad()
                defaultColor = btn_save.backgroundColor!

        addTextFieldDelegate()
        btn_delete.isHidden = true
        if editIndex != -1 {
            
            btn_delete.isHidden = false
            setTravellerEditingInfo()
        }

        // Do any additional setup after loading the view.
    }
    
    func addTextFieldDelegate() {
        
        // delegate...
        firstName_TF.delegate = self
        lastName_TF.delegate = self

    }
    
    func addingMainTitle() {
        
        // Main Titles...
        if formType == .Adult {
            
            mainTitle_lbl.text = "Add Adult"
            if editIndex != -1 {
                mainTitle_lbl.text = "Update Adult"
            }
        }
        else if formType == .Child {
            
            mainTitle_lbl.text = "Add Child"
            if editIndex != -1 {
                mainTitle_lbl.text = "Update Child"
            }
        }
        else if formType == .Infant {
            
            mainTitle_lbl.text = "Add Infant"
            if editIndex != -1 {
                mainTitle_lbl.text = "Update Infant"
            }
        }
        else {}
        
        
        // replace titels for child and infant...
        if formType != .Adult {
            for childView in titlesMain_View.subviews {
                if childView is UIButton {
                    
                    let btn = childView as! UIButton
                    if btn.tag == 10 {
                        btn.setTitle("Miss", for: .normal)
                    }
                    else if btn.tag == 11 {
                        btn.setTitle("Mstr", for: .normal)
                    }
                    else {
                        btn.isHidden = true
                    }
                }
            }
        }
    }
    func getTitleGenderValue() {
        
        if title_name == "Mr" {
            title_value = "1"
            gender_value = "1"
        }
        else if title_name == "Ms" {
            title_value = "2"
            gender_value = "2"
        }
        else if title_name == "Miss" {
            title_value = "3"
            gender_value = "2"
        }
        else if title_name == " Master " {
            title_value = "4"
            gender_value = "1"
        }
        else if title_name == "Mrs" {
            title_value = "5"
            gender_value = "2"
        }
        else if title_name == "Mstr" {
            title_value = "6"
            gender_value = "1"
        }
        else {}

    }
    func addTravellerInfo() {
        
        getTitleGenderValue()
        var model = SATravellerItem.init()
        model.title_value = title_value
        model.gender_value = gender_value
        model.title_name = title_name
        model.first_name = firstName_TF.text
        model.last_name = lastName_TF.text
        model.dateOf_birth = DOB_TF.text
        
        
        if formType == .Child {
                
            model.person_type = "Child"
            SATravellerModel.childArray.append(model)
            
        } else if formType == .Infant {
            model.person_type = "Infant"
            SATravellerModel.infantArray.append(model)
        } else {
            SATravellerModel.adultArray.append(model)
        }
    }
    
    func updateTravellerForm(index: Int) {
        
        if formType == .Child {
            
            var model = SATravellerModel.childArray[index]
            model.title_name = title_name
            model.first_name = firstName_TF.text
            model.last_name = lastName_TF.text
            model.dateOf_birth = DOB_TF.text
            model.person_type = "Child"

            SATravellerModel.childArray[index] = model
        }
        else if formType == .Infant {
            
            var model = SATravellerModel.infantArray[index]
            model.title_name = title_name
            model.first_name = firstName_TF.text
            model.last_name = lastName_TF.text
            model.dateOf_birth = DOB_TF.text
            model.person_type = "Infant"
            
            
            SATravellerModel.infantArray[index] = model
        }
        else {
            
            var model = SATravellerModel.adultArray[index]
            model.title_name = title_name
            model.first_name = firstName_TF.text
            model.last_name = lastName_TF.text
            model.dateOf_birth = DOB_TF.text
            model.person_type = "Adult"

            
            SATravellerModel.adultArray[index] = model
        }
    }
    func deleteTravellerInfo(index: Int) {
        
        if formType == .Child {
            SATravellerModel.childArray.remove(at: index)
        } else if formType == .Infant {
            SATravellerModel.infantArray.remove(at: index)
        } else {
            SATravellerModel.adultArray.remove(at: index)
        }
        
        self.delegate?.addOrUpdate_TravellerSending(Reload: true)
        self.navigationController?.popViewController(animated: true)
    }
    func setTravellerEditingInfo()  {
        
        // main title...
        if formType == .Adult {
            travellerModel = SATravellerModel.adultArray[editIndex]
        }
        else if formType == .Child {
            travellerModel = SATravellerModel.childArray[editIndex]
        }
        else if formType == .Infant {
            travellerModel = SATravellerModel.infantArray[editIndex]
        } else {}
        
        // display informations...
        firstName_TF.text = travellerModel?.first_name
        lastName_TF.text = travellerModel?.last_name
        DOB_TF.text = travellerModel?.dateOf_birth
        
        // ios and title indexs...
        title_name = travellerModel?.title_name ?? "Mr"
        title_value = travellerModel?.title_value ?? "1"
        gender_value = travellerModel?.gender_value ?? "1"
        titlesSelectionColor()
    }
    func travellerFormValidaiton() {
        
        self.view.isUserInteractionEnabled = false
        
        // form validations...
        let whitespace = CharacterSet.whitespacesAndNewlines
        var messageStr = ""
        
        if firstName_TF.text?.count == 0 || firstName_TF.text?.trimmingCharacters(in: whitespace).count == 0 {
            messageStr = "Please enter first name"
        }
        else if !(firstName_TF.text?.isValidName())! {
            messageStr = "Please enter valid first name"
        }
        else if lastName_TF.text?.count == 0 || lastName_TF.text?.trimmingCharacters(in: whitespace).count == 0 {
            messageStr = "Please enter last name"
        }
        else if !(lastName_TF.text?.isValidName())! {
            messageStr = "Please enter valid last name"
        }
//        else if DOB_TF.text?.count == 0 || DOB_TF.text?.trimmingCharacters(in: whitespace).count == 0   {
//            messageStr = "Please select date of birth"
//        }

        else{}
        
            
        // validation...
        if messageStr.count != 0 {
//            self.view.makeToast(message: messageStr)
        }
        else {
            
            if editIndex != -1  {
                updateTravellerForm(index: editIndex)
                self.delegate?.addOrUpdate_TravellerSending(Reload: true)
                self.navigationController?.popViewController(animated: true)
                
            } else {
                self.addTravellerInfo()
                self.delegate?.addOrUpdate_TravellerSending(Reload: true)
                self.navigationController?.popViewController(animated: true)
            }
        }
        self.view.isUserInteractionEnabled = true

    }
    
    @IBAction func backButtonClicked(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func deleteButtonAction(_ sender: UIButton) {
        
        // delete alert...
        let deleteAlert = UIAlertController.init(title: "Alert!",
                                                 message: String.init(format: "Do you want delete %@", (travellerModel?.first_name)!),
                                                 preferredStyle: .alert)
        let okAction = UIAlertAction.init(title: "Proceed", style: .default, handler: { (action:UIAlertAction) in
            
            // delete passenger...
            self.deleteTravellerInfo(index: self.editIndex)
        })
        deleteAlert.addAction(okAction)
        deleteAlert.addAction(UIAlertAction.init(title: "Cancel", style: .cancel, handler: nil))
        self.present(deleteAlert, animated: true, completion: nil)
    }
    @IBAction func titlesButtonsClicked(_ sender: UIButton) {
        title_name = sender.currentTitle!
        titlesSelectionColor()
    }
    @IBAction func saveButtonClicked(_ sender: UIButton) {
        travellerFormValidaiton()
    }
    func titlesSelectionColor() {
        
        // selection color changing...
        for childView in titlesMain_View.subviews {
            if childView is UIButton {
                
                let btn = childView as! UIButton
                btn.backgroundColor = UIColor.white
                btn.setTitleColor(defaultColor, for: .normal)
                
                if btn.currentTitle == title_name {
                    btn.backgroundColor = defaultColor
                    btn.setTitleColor(UIColor.white, for: .normal)
                }
            }
        }
    }
    
    func dismissKeyboardMethod() {
        
        // resigns...
        firstName_TF.resignFirstResponder()
        lastName_TF.resignFirstResponder()
    }
}
extension String {
    func isValidName() -> Bool {
        let RegEx = "[A-Za-z\\s]{3,18}$"
        let Test = NSPredicate(format:"SELF MATCHES %@", RegEx)
        return Test.evaluate(with: self)
    }
    func isValidPhone() -> Bool {
        
        let phoneRegex = "[0-9]{8,15}$" //"^[0-9+]{0,1}+[0-9]{5,16}$"
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: self)
    }
    func isValidEmailAddress() -> Bool {
        
        // create a regex string...
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,4}"
        
        // create predicate with format matching your regex string...
        let predicateTest = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return predicateTest.evaluate(with: self)
    }
}
