//
//  SAReviewIternaryVC.swift
//  DemoCalendar
//
//  Created by Rahul on 26/05/25.
//

import UIKit
struct Review {
    static var rentals: [RentalItem] = []
    static var allRoutes: [RouteGroup] = []
}


class SAReviewIternaryVC: UIViewController {
    
    @IBOutlet weak var view_header: UIView!
    @IBOutlet weak var tbl_iternary: UITableView!
    @IBOutlet weak var tbl_iternaryCHeight: NSLayoutConstraint!
    @IBOutlet weak var tbl_carRetanls: UITableView!
    @IBOutlet weak var tbl_carRetanlsCHeight: NSLayoutConstraint!
    
    @IBOutlet weak var viewRentalFare: UIStackView!
    
    @IBOutlet weak var tbl_rentalFare: UITableView!
    @IBOutlet weak var tbl_rentalFareCHeight: NSLayoutConstraint!
    
    var cellHeights: [IndexPath: CGFloat] = [:]
    
    @IBOutlet weak var view_rental: UIView!
    var rentals: [String: [RentalItem]] = [:]//[RentalItem] = []
    var allRoutes: [RouteGroup] = []
    
    var flatRentals: [RentalItem] {
        return rentals.flatMap { $0.value }
    }
    var rentalCategoryKeys: [String] {
        return rentals.keys.sorted()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view_header.viewShadow()
        view_rental.isHidden = false
        
        if rentals.isEmpty {
            view_rental.isHidden = true
        }
        //        rentals.count
        rentals.forEach { item in
            print(item)
        }
        tbl_iternary.delegate = self
        tbl_iternary.dataSource = self
        tbl_iternary.rowHeight = UITableView.automaticDimension
        //        tbl_iternary.reloadData()
        
        tbl_carRetanls.delegate = self
        tbl_carRetanls.dataSource = self
        tbl_carRetanls.rowHeight = UITableView.automaticDimension
        tbl_carRetanls.reloadData()
        
        tbl_rentalFare.delegate = self
        tbl_rentalFare.dataSource = self
        tbl_rentalFare.rowHeight = UITableView.automaticDimension
        tbl_rentalFare.reloadData()
    }
    
    func updateMainTableViewHeight() {
        let totalHeight = cellHeights.values.reduce(0, +)
        
        tbl_iternaryCHeight.constant = totalHeight
        print("totalHeight \(totalHeight)")
        
        //        tbl_carRetanlsCHeight.constant =  CGFloat(162 * rentals.count)
        tbl_carRetanlsCHeight.constant =  CGFloat(162 * flatRentals.count)
        tbl_rentalFareCHeight.constant = CGFloat(40 * rentalCategoryKeys.count)
        view.layoutIfNeeded()
        
    }
    
    @IBAction func backbtnAction(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    @IBAction func continueBtnAction(_ sender: UIButton){
        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SATravellerListVC") as! SATravellerListVC
        self.navigationController?.pushViewController(destVC, animated: true)
        
    }
}
extension SAReviewIternaryVC: UITableViewDelegate, UITableViewDataSource {
    // MARK:- UITableViewDelegate
    func numberOfSections(in tableView: UITableView) -> Int { 1 }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == tbl_carRetanls {
            return UITableView.automaticDimension
        }else if tableView == tbl_rentalFare {
            return 40
        }else{
            return cellHeights[indexPath] ?? UITableView.automaticDimension
        }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == tbl_iternary {
            return allRoutes.count
        } else if tableView == tbl_rentalFare {
            return rentalCategoryKeys.count
        }
        else{
            //            return rentals.count
            return flatRentals.count
        }
        
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == tbl_carRetanls {
            // cell creation...
            var cell = tableView.dequeueReusableCell(withIdentifier: "SAReviewRentalServicesTVCell") as? SAReviewRentalServicesTVCell
            if cell == nil {
                tableView.register(UINib(nibName: "SAReviewRentalServicesTVCell", bundle: nil), forCellReuseIdentifier: "SAReviewRentalServicesTVCell")
                cell = tableView.dequeueReusableCell(withIdentifier: "SAReviewRentalServicesTVCell") as? SAReviewRentalServicesTVCell
            }
            //            let item = rentals[indexPath.row]
            let item = flatRentals[indexPath.row]
            cell?.configureCell(model: item)
            return cell!
        } else if tableView == tbl_rentalFare {
            let cell = tableView.dequeueReusableCell(withIdentifier: "PriceFAreCell", for: indexPath) as! PriceFAreCell
               let key = rentalCategoryKeys[indexPath.row]
               let items = rentals[key] ?? []
//               let total = items.reduce(0) { $0 + ($1.totalPrice ?? 0) }
               cell.lbl_title.text = key
               cell.lbl_price.text = "AUD 100"
               return cell
            
            
        } else{
            // cell creation...
            var cell = tableView.dequeueReusableCell(withIdentifier: "SAReviewItineraryTVCell") as? SAReviewItineraryTVCell
            if cell == nil {
                tableView.register(UINib(nibName: "SAReviewItineraryTVCell", bundle: nil), forCellReuseIdentifier: "SAReviewItineraryTVCell")
                cell = tableView.dequeueReusableCell(withIdentifier: "SAReviewItineraryTVCell") as? SAReviewItineraryTVCell
            }
            // search color...
            print("main cell height : \(cell?.frame.height ?? 0)")
            cell?.indexPath = indexPath
            cell?.delegate = self
            cell?.configure(with: allRoutes[indexPath.row])
            cell?.contentView.backgroundColor = .gray
            cell?.selectionStyle = .none
            return cell!
        }
        
    }
}
extension SAReviewIternaryVC: SAReviewItineraryTVCellDelegate {
    func didUpdateReloadTableView(height: CGFloat, at indexPath: IndexPath) {
        if cellHeights[indexPath] != height {
            cellHeights[indexPath] = height
            tbl_iternary.beginUpdates()
            tbl_iternary.endUpdates()
            updateMainTableViewHeight()
        }
    }
}

