//
//  ShowArroundReviewViewController.swift
//  DemoCalendar
//
//  Created by Rahul on 15/05/25.
//

import UIKit
import UIKit
struct RouteGroup {
    var routes: [RouteModel]
    var timeAndDate: String
    var routeName: String
    var routeHrs: String
}



class ShowArroundReviewViewController: UIViewController, PopupViewControllerDelegate, SARentalServicePopupDelegate {
    func rentalPopupDidFinish() {
        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SAAvailableRentalServiceVC") as! SAAvailableRentalServiceVC
        self.navigationController?.pushViewController(destVC, animated: true)
    }
    func rentalPopupWithNo() {
        
        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SAReviewIternaryVC") as! SAReviewIternaryVC
        destVC.allRoutes = self.allRoutes
        self.navigationController?.pushViewController(destVC, animated: true)

    }
    func popupViewControllerDidFinish(selectedData: [RouteModel]) {
        print(selectedData)
        for model in selectedData {
            allRoutes[currentIndexPath.row].routes.append(model)
        }
                    tbl_hotelsList.reloadRows(at: [currentIndexPath], with: .automatic)

//        for label in selectedData.keys {
//            let newRoute = RouteModel(hour: "24Hr", label: label, imageName: "6th_image")
//            allRoutes[currentIndexPath.row].routes.append(newRoute)
//            tbl_hotelsList.reloadRows(at: [currentIndexPath], with: .automatic)
//            
//            //        selectedData.keys.forEach {
//            //            self.allRoutes[currentIndexPath.row].append(RouteModel(hour: "24Hr", label: $0, imageName: "6th_image"))
//            tbl_hotelsList.reloadRows(at: [currentIndexPath], with: .automatic)
//            //        }
//            
////            DispatchQueue.main.async {
////                self.showRentalPopup()
////            }
//        }
    }
    
    @IBOutlet weak var tbl_hotelsList: UITableView!
    @IBOutlet weak var tbl_hotelsListHeightConstraint: NSLayoutConstraint!
    //    private var allRoutes: [[RouteModel]] = []
    private var allRoutes: [RouteGroup] = []
    var currentIndexPath: IndexPath = IndexPath(row: 0, section: 0)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupAllRoutes()
        
        tbl_hotelsList.delegate = self
        tbl_hotelsList.dataSource = self
        tbl_hotelsList.rowHeight = UITableView.automaticDimension
        tbl_hotelsList.reloadData()
        
    }
    
//    private func setupAllRoutes() {
//        allRoutes = [
//            RouteGroup(
//                routes: [
//                    RouteModel(
//                        hour: "12 Hrs", label: "Bangalore", imageName: "3rd_image",
//                        attractions: [
//                            Item(id: UUID(), name: "Lalbagh Botanical Garden"),
//                        ],
//                        shopping: [
//                            Item(id: UUID(), name: "Orion Mall")
//                        ],
//                        placeToEat: [
//                            Item(id: UUID(), name: "Vidyarthi Bhavan")
//                        ],
//                        health: [
//                            Item(id: UUID(), name: "Apollo Hospital")
//                        ]
//                    ),
//                    RouteModel(
//                        hour: "12 Hrs", label: "Mysore", imageName: "3rd_image",
//                        attractions: [
//                            Item(id: UUID(), name: "Mysore Palace"),
//                        ],
//                        shopping: [
//                            Item(id: UUID(), name: "Devaraja Market")
//                        ],
//                        placeToEat: [
//                            Item(id: UUID(), name: "Hotel Mylari")
//                        ],
//                        health: [
//                            Item(id: UUID(), name: "Apollo BGS Hospitals")
//                        ]
//                    ),
//                    RouteModel(
//                        hour: "12 Hrs", label: "Mangalore", imageName: "3rd_image",
//                        attractions: [
//                            Item(id: UUID(), name: "Kadri Manjunath Temple")
//                        ],
//                        shopping: [
//                            Item(id: UUID(), name: "City Centre Mall")
//                        ],
//                        placeToEat: [
//                            Item(id: UUID(), name: "Machali")
//                        ],
//                        health: [
//                            Item(id: UUID(), name: "A J Hospital")
//                        ]
//                    ),
//                ],
//                timeAndDate: "2025-05-30 14:08:54 +0000",
//                routeName: "Route A",
//                routeHrs: "24 Hrs"
//            ),
//            RouteGroup(
//                routes: [
//                    RouteModel(
//                        hour: "12 Hrs", label: "Tumkur", imageName: "3rd_image",
//                        attractions: [
//                            Item(id: UUID(), name: "Siddaganga Mutt")
//                        ],
//                        shopping: [
//                            Item(id: UUID(), name: "Local Markets")
//                        ],
//                        placeToEat: [
//                            Item(id: UUID(), name: "Sri Krishna Bhavan")
//                        ],
//                        health: [
//                            Item(id: UUID(), name: "Siddaganga Hospital")
//                        ]
//                    ),
//                    RouteModel(
//                        hour: "12 Hrs", label: "Chikkamagaluru", imageName: "3rd_image",
//                        attractions: [
//                            Item(id: UUID(), name: "Baba Budangiri")
//                        ],
//                        shopping: [
//                            Item(id: UUID(), name: "Coffee Souvenirs")
//                        ],
//                        placeToEat: [
//                            Item(id: UUID(), name: "Hotel Grand Krishna")
//                        ],
//                        health: [
//                            Item(id: UUID(), name: "Adichunchanagiri Hospital")
//                        ]
//                    )
//                ],
//                timeAndDate: "2025-05-31 14:08:54 +0000",
//                routeName: "Route B",
//                routeHrs: "12 Hrs"
//            )
//        ]
//    }
    
    private func setupAllRoutes() {
        allRoutes = [
            RouteGroup(
                routes: [
                    RouteModel(
                        hour: "12 Hrs", label: "Bangalore", imageName: "3rd_image",
                        attractions: [
                            Item(id: UUID(), name: "Lalbagh Botanical Garden", imageName: "4th_image")
                        ],
                        shopping: [
                            Item(id: UUID(), name: "Orion Mall", imageName: "2nd_image")
                        ],
                        placeToEat: [
                            Item(id: UUID(), name: "Vidyarthi Bhavan", imageName: "1st_image")
                        ],
                        health: [
                            Item(id: UUID(), name: "Apollo Hospital", imageName: "5th_image")
                        ]
                    ),
                    RouteModel(
                        hour: "12 Hrs", label: "Mysore", imageName: "3rd_image",
                        attractions: [
                            Item(id: UUID(), name: "Mysore Palace", imageName: "4th_image")
                        ],
                        shopping: [
                            Item(id: UUID(), name: "Devaraja Market", imageName: "2nd_image")
                        ],
                        placeToEat: [
                            Item(id: UUID(), name: "Hotel Mylari", imageName: "1st_image")
                        ],
                        health: [
                            Item(id: UUID(), name: "Apollo BGS Hospitals", imageName: "5th_image")
                        ]
                    ),
                    RouteModel(
                        hour: "12 Hrs", label: "Mangalore", imageName: "3rd_image",
                        attractions: [
                            Item(id: UUID(), name: "Kadri Manjunath Temple", imageName: "4th_image")
                        ],
                        shopping: [
                            Item(id: UUID(), name: "City Centre Mall", imageName: "2nd_image")
                        ],
                        placeToEat: [
                            Item(id: UUID(), name: "Machali", imageName: "1st_image")
                        ],
                        health: [
                            Item(id: UUID(), name: "A J Hospital", imageName: "5th_image")
                        ]
                    ),
                ],
                timeAndDate: "2025-05-30 14:08:54 +0000",
                routeName: "Route A",
                routeHrs: "24 Hrs"
            ),
            RouteGroup(
                routes: [
                    RouteModel(
                        hour: "12 Hrs", label: "Tumkur", imageName: "3rd_image",
                        attractions: [
                            Item(id: UUID(), name: "Siddaganga Mutt", imageName: "4th_image")
                        ],
                        shopping: [
                            Item(id: UUID(), name: "Local Markets", imageName: "2nd_image")
                        ],
                        placeToEat: [
                            Item(id: UUID(), name: "Sri Krishna Bhavan", imageName: "1st_image")
                        ],
                        health: [
                            Item(id: UUID(), name: "Siddaganga Hospital", imageName: "5th_image")
                        ]
                    ),
                    RouteModel(
                        hour: "12 Hrs", label: "Chikkamagaluru", imageName: "3rd_image",
                        attractions: [
                            Item(id: UUID(), name: "Baba Budangiri", imageName: "4th_image")
                        ],
                        shopping: [
                            Item(id: UUID(), name: "Coffee Souvenirs", imageName: "2nd_image")
                        ],
                        placeToEat: [
                            Item(id: UUID(), name: "Hotel Grand Krishna", imageName: "1st_image")
                        ],
                        health: [
                            Item(id: UUID(), name: "Adichunchanagiri Hospital", imageName: "5th_image")
                        ]
                    )
                ],
                timeAndDate: "2025-05-31 14:08:54 +0000",
                routeName: "Route B",
                routeHrs: "12 Hrs"
            )
        ]
    }
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func bookNowAction(_ sender: Any) {
        Review.allRoutes = allRoutes
        showRentalPopup()
    }
    @IBAction func showFixedRouteBtnAction(_ sender: Any) {
        showFixedRoutePopus()
    }
    private func adjustTableViewHeight() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            guard let self = self else { return }
            self.tbl_hotelsList.layoutIfNeeded()
            let calculatedHeight = self.tbl_hotelsList.contentSize.height
            self.tbl_hotelsListHeightConstraint.constant = calculatedHeight
            self.view.layoutIfNeeded() // Force the view to update
        }
    }
    // In your UITableViewController or UIViewController with UITableView
    func updateCellHeight(at indexPath: IndexPath) {
        tbl_hotelsList.beginUpdates()
        tbl_hotelsList.endUpdates()
    }
    
    private func presentPopup(for indexPath: IndexPath) {
        self.currentIndexPath = indexPath
        let popupVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SACustomizeRoutePopupVC") as! SACustomizeRoutePopupVC
        popupVC.modalPresentationStyle = .overFullScreen // Full screen with background dim
        popupVC.modalTransitionStyle = .crossDissolve   // Smooth transition
        popupVC.delegate = self
        present(popupVC, animated: true, completion: nil)
        //        showRentalPopup()
        
    }
    func showFixedRoutePopus(){
//                let popupVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SAFixedRoutePopupVC") as! SAFixedRoutePopupVC
//                popupVC.modalPresentationStyle = .overFullScreen // Full screen with background dim
//                popupVC.modalTransitionStyle = .crossDissolve   // Smooth transition
//                present(popupVC, animated: true, completion: nil)
        
        
        let popupVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "NewSAFixedRoutePopupVC") as! NewSAFixedRoutePopupVC
        popupVC.routes = [
            RouteModel(hour: "08:00", label: "Bangalore", imageName: "3rd_image"),
            RouteModel(hour: "09:00", label: "Mysore", imageName: "2nd_image"),
            RouteModel(hour: "10:00", label: "Mangalore", imageName: "2nd_image"),
            RouteModel(hour: "11:00", label: "Coorg", imageName: "7th_image"),
            RouteModel(hour: "09:00", label: "Hampi", imageName: "2nd_image"),
            RouteModel(hour: "10:00", label: "Shivanasamudra", imageName: "2nd_image"),
            RouteModel(hour: "08:00", label: "Nagarhole", imageName: "3rd_image"),
            RouteModel(hour: "09:00", label: "Bandipur", imageName: "2nd_image"),
        ]
                        popupVC.modalPresentationStyle = .overFullScreen // Full screen with background dim
                        popupVC.modalTransitionStyle = .crossDissolve   // Smooth transition

                        present(popupVC, animated: true, completion: nil)
    }
    func showRentalPopup(){
        let popupVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "SAAddRentalServicePopupVC") as! SAAddRentalServicePopupVC
        popupVC.modalPresentationStyle = .overFullScreen // Full screen with background dim
        popupVC.modalTransitionStyle = .crossDissolve   // Smooth transition
                popupVC.delegate = self
        present(popupVC, animated: true, completion: nil)
        
    }
    func addDateToItem(tag: Int, date: Date) {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss Z"
        let dateString = formatter.string(from: date)
        allRoutes[tag].timeAndDate = dateString
        tbl_hotelsList.reloadRows(at: [IndexPath(row: tag, section: 0)], with: .automatic)
    }
    
    func deleteRouteItem(section: Int, index: Int) {
        guard allRoutes.indices.contains(section),
              allRoutes[section].routes.indices.contains(index) else { return }
        
        allRoutes[section].routes.remove(at: index)
        
        if allRoutes[section].routes.isEmpty {
            allRoutes.remove(at: section)
            tbl_hotelsList.deleteSections(IndexSet(integer: section), with: .automatic)
        } else {
            tbl_hotelsList.reloadRows(at: [IndexPath(row: section, section: 0)], with: .automatic)
        }
    }
}
extension ShowArroundReviewViewController: UITableViewDelegate, UITableViewDataSource {
    
    // MARK:- UITableViewDelegate
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return allRoutes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
       /* // cell creation...
        var cell = tableView.dequeueReusableCell(withIdentifier: "SAAddCostomRouteTVCell") as? SAAddCostomRouteTVCell
        if cell == nil {
            tableView.register(UINib(nibName: "SAAddCostomRouteTVCell", bundle: nil), forCellReuseIdentifier: "SAAddCostomRouteTVCell")
            cell = tableView.dequeueReusableCell(withIdentifier: "SAAddCostomRouteTVCell") as? SAAddCostomRouteTVCell
        }
        // search color...
        cell?.lbl_dayNo.text = "Day \(indexPath.row + 1)"
        
        cell?.configure(with: allRoutes[indexPath.row], section: indexPath.row)
        cell?.addButtonTapped = { [weak self] in
            self?.presentPopup(for: indexPath)
        }
        cell?.parentDeleteHandler = { [weak self] section, item in
            self?.deleteRouteItem(section: section, index: item)
        }
        cell?.onTimeSelected =  { [weak self] section, date in
            guard let self = self else { return }
            self.addDateToItem(tag: section, date: date)
        }
        adjustTableViewHeight()
        cell?.selectionStyle = .none
        return cell!*/
        
        var cell = tableView.dequeueReusableCell(withIdentifier: "NewSAAddCostomRouteTVCell") as? NewSAAddCostomRouteTVCell
        if cell == nil {
            tableView.register(UINib(nibName: "NewSAAddCostomRouteTVCell", bundle: nil), forCellReuseIdentifier: "NewSAAddCostomRouteTVCell")
            cell = tableView.dequeueReusableCell(withIdentifier: "NewSAAddCostomRouteTVCell") as? NewSAAddCostomRouteTVCell
        }
        cell?.lbl_dayNo.text = "Day \(indexPath.row + 1)"
        cell?.confugerCell(routes: allRoutes[indexPath.row], section: indexPath.row)
        cell?.addButtonTapped = { [weak self] in
            self?.presentPopup(for: indexPath)
        }
        cell?.parentDeleteHandler = { [weak self] section, item in
            self?.deleteRouteItem(section: section, index: item)
        }
        cell?.onTimeSelected =  { [weak self] section, date in
            guard let self = self else { return }
            self.addDateToItem(tag: section, date: date)
        }
        adjustTableViewHeight()
        cell?.selectionStyle = .none
        return cell!
    }
    
}
extension UIView {
    func superview<T: UIView>(of type: T.Type) -> T? {
        var view = self.superview
        while view != nil {
            if let match = view as? T {
                return match
            }
            view = view?.superview
        }
        return nil
    }
}



