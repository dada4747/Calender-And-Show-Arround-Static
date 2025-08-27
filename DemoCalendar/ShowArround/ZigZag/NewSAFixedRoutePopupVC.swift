//
//  NewSAFixedRoutePopupVC.swift
//  DemoCalendar
//
//  Created by Rahul on 26/05/25.
//

import UIKit

class NewSAFixedRoutePopupVC: UIViewController, UITableViewDelegate, UITableViewDataSource {
//    struct RouteModel {
//        let hour: String
//        let label: String
//        let imageName: String
//    }

    var routes: [RouteModel] = []
//        RouteModel(hour: "08:00", label: "Route 1", imageName: "3rd_image"),
//        RouteModel(hour: "09:00", label: "Route 2", imageName: "2nd_image"),
//        RouteModel(hour: "10:00", label: "Route 3", imageName: "2nd_image"),
//        RouteModel(hour: "11:00", label: "Route 4", imageName: "6th_image"),
//        RouteModel(hour: "12:00", label: "Route 5", imageName: "6th_image"),
//        RouteModel(hour: "13:00", label: "Route 6", imageName: "6th_image")
//    ]

    var groupedRoutes: [[IndexedRoute]] = []
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var heightConstraint: NSLayoutConstraint!

    func regroupRoutes() {
        groupedRoutes = stride(from: 0, to: routes.count, by: 2).map { start in
            let end = min(start + 2, routes.count)
            return (start..<end).map { IndexedRoute(model: routes[$0], globalIndex: $0) }
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        regroupRoutes()
        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        tableView.layoutIfNeeded()
        let tableContentHeight = tableView.contentSize.height + 148
        let maxAllowedHeight = UIScreen.main.bounds.height * 0.7
        heightConstraint.constant = min(tableContentHeight, maxAllowedHeight)
    }

    @IBAction func hideBtnAction(_ sender: Any) {
        dismiss(animated: true)
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return groupedRoutes.count * 2 - 1
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return indexPath.section % 2 == 0 ? 120 : 100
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
            cell?.hideRemoveOnFirstCell = true
            cell?.fromVC = "Fixed"
            cell?.routes = groupedRoutes[index]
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
