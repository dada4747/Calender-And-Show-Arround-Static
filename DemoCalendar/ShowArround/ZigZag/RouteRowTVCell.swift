//
//  RouteRowTVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 26/05/25.
//

import UIKit

class RouteRowTVCell: UITableViewCell {

    @IBOutlet weak var collectionView: UICollectionView!
    var hideRemoveOnFirstCell = false
    public var items: [(item: Any, globalIndex: Int?)] = []
    var parentDeleteHandler: ((Int, Int) -> Void)?
    var isLastRow: Bool = false
    var addButtonTapped: (() -> Void)?
    var fromVC = ""
    var routes: [IndexedRoute] = [] {
        didSet {
            items = []
            for i in 0..<routes.count {
                let current = routes[i]
                items.append((item: current.model, globalIndex: current.globalIndex))
                if i % 2 == 0 && i + 1 < routes.count {
                    items.append((item: "arrow", globalIndex: nil))
                }
            }
            collectionView.reloadData()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionview()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setupCollectionview(){
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        // layout.itemSize = CGSize(width: 150, height: 80)
        layout.estimatedItemSize = .zero
        layout.minimumInteritemSpacing = 0
        layout.sectionInset = .zero
        layout.minimumLineSpacing = 0
        
        collectionView.delegate = self
        collectionView.dataSource = self

        
        collectionView.register(UINib(nibName: "RouteCVCell", bundle: nil), forCellWithReuseIdentifier: "RouteCVCell")
        collectionView.register(UINib(nibName: "RouteArrowCVCell", bundle: nil), forCellWithReuseIdentifier: "RouteArrowCVCell")
        collectionView.register(UINib(nibName: "AddRouteCVCell", bundle: nil), forCellWithReuseIdentifier: "AddRouteCVCell")

        
    }
}
extension RouteRowTVCell: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let data = items[indexPath.item]
        if let route = data.item as? RouteModel, route.label != "add" {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RouteCVCell", for: indexPath) as! RouteCVCell
            var hideRemove : Bool = false
            if fromVC == "Fixed" {
                hideRemove = true
            }else {
                 hideRemove = hideRemoveOnFirstCell && indexPath.item == 0
            }
            
            cell.configure(with: route.imageName ?? "ic_placeholder", name: route.label, indexPath: indexPath, delegate: self, globalIndex: data.globalIndex!)
            cell.view_remove.isHidden = hideRemove
            return cell
        } else if let route = data.item as? RouteModel, route.label == "add" {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AddRouteCVCell", for: indexPath) as! AddRouteCVCell
            cell.delegate = self
            return cell
        } else if let type = data.item as? String, type == "arrow" {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RouteArrowCVCell", for: indexPath) as! RouteArrowCVCell
            return cell
        } else {
            fatalError("Unknown item")
        }
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let data = items[indexPath.item]
        let height: CGFloat = 120

        let routeCellCount = items.filter {
            if let s = $0.item as? String { return s != "arrow" }
            return $0.item is RouteModel
        }.count
        let arrowCellCount = items.filter { ($0.item as? String) == "arrow" }.count
        let totalSpacing: CGFloat = 0
        let totalRouteWidth: CGFloat = CGFloat(routeCellCount) * 80
        let remainingWidth = collectionView.bounds.width - totalRouteWidth - totalSpacing
    var minusValue = 0
//        if let route = data.item as? RouteModel {
//            if route.label == "add" {
//                minusValue = 20
//            }
//
//        }
        if let route = data.item as? RouteModel {
//            if route.label == "add" {
//                return CGSize(width: 100, height: height)
//            }else{
                return CGSize(width: 80, height: height)
//            }
        } else if let type = data.item as? String, type == "arrow" {
            let arrowWidth = arrowCellCount > 0 ? remainingWidth / CGFloat(arrowCellCount) : 0
            return CGSize(width: arrowWidth - CGFloat(minusValue), height: height)
        } else {
            return CGSize(width: 80, height: height)
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
}

extension RouteRowTVCell: SAAddLocationCVCellDelegate {
    func didTapAddPlace() {
        addButtonTapped!()
    }

}
extension RouteRowTVCell: RouteCVCellDelegate {
    
    func didTapRemove(at globalIndex: Int) {
        parentDeleteHandler?(globalIndex, 0)
    }
}
