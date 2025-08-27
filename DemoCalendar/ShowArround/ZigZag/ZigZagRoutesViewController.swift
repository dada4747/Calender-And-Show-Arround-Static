//
//  ZigZagRoutesViewController.swift
//  DemoCalendar
//
//  Created by Rahul on 26/05/25.
//

import UIKit

struct IndexedRoute {
    let model: RouteModel
    let globalIndex: Int
}

class ZigZagRoutesViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    var routes: [RouteModel] = [
        RouteModel(hour: "08:00", label: "Route 1", imageName: "3rd_image"),
        RouteModel(hour: "09:00", label: "Route 2", imageName: "2nd_image"),
        RouteModel(hour: "10:00", label: "Route 3", imageName: "2nd_image"),
//        RouteModel(hour: "11:00", label: "Route 4", imageName: "6th_image"),
//        RouteModel(hour: "11:00", label: "Route 5", imageName: "6th_image"),
//        RouteModel(hour: "11:00", label: "Route 7", imageName: "6th_image")
    ]

    var groupedRoutes: [[IndexedRoute]] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        regroupRoutes()
        let height = calculateTableViewHeight()
        print("TableView content height: \(height)")

        tableView.delegate = self
        tableView.dataSource = self
        tableView.separatorStyle = .none
    }
    func calculateTableViewHeight() -> CGFloat {
        let totalGroups = groupedRoutes.count
        let routeSectionHeight: CGFloat = 120
        let arrowSectionHeight: CGFloat = 100
        return CGFloat(totalGroups) * routeSectionHeight + CGFloat(max(0, totalGroups - 1)) * arrowSectionHeight
    }
    @IBAction func nextBtnClick(_ sender: Any) {
        
        let destVC = UIStoryboard.init(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "NewSAFixedRoutePopupVC") as! NewSAFixedRoutePopupVC
        destVC.routes = self.routes
        self.navigationController?.pushViewController(destVC, animated: true)

    }
    func regroupRoutes() {
        groupedRoutes = stride(from: 0, to: routes.count, by: 2).map { start in
            let end = min(start + 2, routes.count)
            return (start..<end).map { IndexedRoute(model: routes[$0], globalIndex: $0) }
        }

        if let last = groupedRoutes.last, last.count == 1 {
            groupedRoutes[groupedRoutes.count - 1].append(IndexedRoute(model: RouteModel(hour: "", label: "add", imageName: ""), globalIndex: -1))
        } else {
            groupedRoutes.append([IndexedRoute(model: RouteModel(hour: "", label: "add", imageName: ""), globalIndex: -1)])
        }
    }
    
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
                let nextRouteNumber = self.routes.count + 1
                self.routes.append(RouteModel(hour: "11:00", label: "Route \(nextRouteNumber)", imageName: "6th_image"))
                regroupRoutes()
                self.tableView.reloadData()
            }
            cell?.parentDeleteHandler = { [weak self] globalIndex, _ in
                guard let self = self else { return }
                self.routes.remove(at: globalIndex)
                self.regroupRoutes()
                self.tableView.reloadData()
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





// Minimal reusable UICollectionViewCell subclass for "add" cell
