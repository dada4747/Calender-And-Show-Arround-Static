//
//  SAReviewTVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 26/05/25.
//

import UIKit
protocol SAReviewItineraryTVCellDelegate: AnyObject {
    func didUpdateReloadTableView(height: CGFloat, at indexPath: IndexPath)
}

class SAReviewItineraryTVCell: UITableViewCell {

    @IBOutlet weak var tbl_route: UITableView!
    weak var delegate: SAReviewItineraryTVCellDelegate?
    var indexPath: IndexPath?
    var displayRows: [Item] = []

    var rout : RouteGroup?// = []
    override func awakeFromNib() {
        super.awakeFromNib()
        tbl_route.delegate = self
        tbl_route.dataSource = self
        tbl_route.rowHeight = UITableView.automaticDimension
        tbl_route.estimatedRowHeight = 64    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func configure(with items: RouteGroup) {
        self.rout = items
        let route = items.routes // replace with actual model
        displayRows = createDisplayItems(from: items)

        DispatchQueue.main.async {
            self.tbl_route.reloadData()
            self.tbl_route.layoutIfNeeded()
            let height = (self.displayRows.count * 64) + 37
            if let indexPath = self.indexPath {
                print(height)
                self.delegate?.didUpdateReloadTableView(height: CGFloat(height), at: indexPath)
            }
        }
    }
    
    func createDisplayItems(from routeGroup: RouteGroup) -> [Item] {
        var result: [Item] = []

//        for group in routeGroups {
        for route in routeGroup.routes {
            result.append(Item(type: "Location", id: UUID(), name: route.label, imageName: route.imageName))

                if let items = route.attractions {
                    result.append(contentsOf: items.map {
                        Item(type: "Attraction Place", id: $0.id, name: $0.name, imageName: $0.imageName)
                    })
                }
                if let items = route.shopping {
                    result.append(contentsOf: items.map {
                        Item(type: "Shopping Place ", id: $0.id, name: $0.name, imageName: $0.imageName)
                    })
                }
                if let items = route.placeToEat {
                    result.append(contentsOf: items.map {
                        (Item(type: "Place to Eat", id: $0.id, name: $0.name, imageName: $0.imageName))
                    })
                }
                if let items = route.health {
                    result.append(contentsOf: items.map {
                        Item(type: "Health", id: $0.id, name: $0.name, imageName: $0.imageName)
                    })
                }
            }
//        }

        return result
    }
}
extension SAReviewItineraryTVCell : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 64//UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return displayRows.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // cell creation...
        var cell = tableView.dequeueReusableCell(withIdentifier: "SAIternaryRouteTVCell") as? SAIternaryRouteTVCell
        print("cell height : \(cell?.frame.height ?? 0)")
        if cell == nil {
            tableView.register(UINib(nibName: "SAIternaryRouteTVCell", bundle: nil), forCellReuseIdentifier: "SAIternaryRouteTVCell")
            cell = tableView.dequeueReusableCell(withIdentifier: "SAIternaryRouteTVCell") as? SAIternaryRouteTVCell
        }
        let data = displayRows[indexPath.row]
        cell?.configure(model: data)
        cell?.selectionStyle = .none
        return cell!
    }
}
