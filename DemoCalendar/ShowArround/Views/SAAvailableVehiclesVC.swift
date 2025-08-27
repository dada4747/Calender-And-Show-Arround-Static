//
//  SAAvailableVehiclesVC.swift
//  DemoCalendar
//
//  Created by Rahul on 23/05/25.
//


import UIKit

class SAAvailableVehiclesVC: UIViewController, SARentalServicePopupDelegate {
    func rentalPopupDidFinish() {
        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SAReviewIternaryVC") as! SAReviewIternaryVC
        destVC.allRoutes = Review.allRoutes
        print(selectedVehiclesPerSection)
        destVC.rentals = selectedVehiclesPerSection//.flatMap{$0.value}
        self.navigationController?.pushViewController(destVC, animated: true)

    }
    
    @IBOutlet weak var view_header: UIView!
    @IBOutlet weak var tbl_vehicleType: UITableView!
    // Property to track selected vehicles by section
    var selectedVehiclesPerSection: [String: [RentalItem]] = [:]
    var allVehiclesByCategory: [String: [RentalItem]] = [:]
    @IBOutlet weak var lbl_selectedCount: UILabel!

    var vehicleCategories: [String] {
        return allVehiclesByCategory
            .filter { !$0.value.isEmpty }
            .map { $0.key }.sorted()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view_header.viewShadow()
        lbl_selectedCount.text = "0 Selected"
        setupTableview()
        tbl_vehicleType.register(UINib(nibName: "SAAvailableVehiclesTVCell", bundle: nil), forCellReuseIdentifier: "SAAvailableVehiclesTVCell")

        tbl_vehicleType.reloadData()
    }
    func setupTableview(){
        tbl_vehicleType.delegate = self
        tbl_vehicleType.dataSource = self
        tbl_vehicleType.rowHeight = UITableView.automaticDimension
        
    }
    
    @IBAction func backBtnAction(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction func nextButtonTapped(_ sender: UIButton) {
        var selectedCategoryTitles: [String] = []
        let sections = selectedVehiclesPerSection.filter{  !$0.value.isEmpty }
        for (section, vehicles) in sections {
//            var category = vehicleCategories.append(section)
//            print("Category \(category): \(vehicles.map { $0.name })")
            print("Category \(section): \(vehicles.map { $0.name })")
            selectedCategoryTitles.append(section)
//                selectedCategoryTitles.append(category)
        }
        if selectedCategoryTitles.isEmpty {
            print("show please select at least one vehicle")
        } else {
            showTimePopup(vehicles: selectedCategoryTitles)
        }
        
    }
    func showTimePopup(vehicles: [String]){
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let vc = storyboard.instantiateViewController(withIdentifier: "SARentalServiceTimePopupVC") as? SARentalServiceTimePopupVC {
            vc.selectedCategories = vehicles
            vc.modalPresentationStyle = .overFullScreen // Full screen with background dim
            vc.modalTransitionStyle = .crossDissolve   // Smooth transition
            //        popupVC.delegate = self
            vc.delegate = self
            present(vc, animated: true, completion: nil)
            
        }
    }
}
extension SAAvailableVehiclesVC:  UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return vehicleCategories.count
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "SAAvailableVehiclesTVCell", for: indexPath) as? SAAvailableVehiclesTVCell else {
            return UITableViewCell()
        }

        let category = vehicleCategories[indexPath.row]
        let vehicles = allVehiclesByCategory[category] ?? []

        cell.configureCell(vehicles: vehicles)
        cell.lbl_vehicleType.text = "Available \(category) Services"
        cell.delegate = self
        cell.selectionStyle = .none
        return cell
    }
    
}
extension SAAvailableVehiclesVC: SAAvailableVehiclesTVCellDelegate {
    func didUpdateSelectedVehicles(_ vehicles: [RentalItem], in cell: SAAvailableVehiclesTVCell) {
        if let indexPath = tbl_vehicleType.indexPath(for: cell) {
//            selectedVehiclesPerSection[indexPath.row] = vehicles
            let category = vehicleCategories[indexPath.row]
            selectedVehiclesPerSection[category] = vehicles
            var count = 0
            selectedVehiclesPerSection.forEach { (section, array) in
                count = count + array.count
            }
            lbl_selectedCount.text = "\(count) Selected"
        }
    }
}
