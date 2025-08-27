//
//  SAAvailableVehiclesTVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 23/05/25.
//

import UIKit
struct RentalItem {
    let rate: String
    let name: String
    let img: String
}
protocol SAAvailableVehiclesTVCellDelegate: AnyObject {
    func didUpdateSelectedVehicles(_ vehicles: [RentalItem], in cell: SAAvailableVehiclesTVCell)
}
class SAAvailableVehiclesTVCell: UITableViewCell {
    @IBOutlet weak var coll_route: UICollectionView!

    @IBOutlet weak var lbl_vehicleType: UILabel!
    @IBOutlet weak var lbl_selectedCount: UILabel!
    
    weak var delegate: SAAvailableVehiclesTVCellDelegate?
    var vehicles : [RentalItem] = []
    private var selectedIndexes: Set<Int> = []

    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
        lbl_selectedCount.isHidden = true
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    private func setupCollectionView() {
        coll_route.dataSource = self
        coll_route.delegate = self
        
        coll_route.register(UINib(nibName: "SAVehicleTypesCVCell", bundle: nil), forCellWithReuseIdentifier: "SAVehicleTypesCVCell")
        
        if let layout = coll_route.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 0
            layout.minimumInteritemSpacing = 0
//            layout.sectionInset = .zero
        }
    }
    func configureCell(vehicles: [RentalItem]){
        self.vehicles = vehicles
        self.selectedIndexes.removeAll()
        lbl_selectedCount.text = "0 Selected"
        coll_route.reloadData()
    }
}
extension SAAvailableVehiclesTVCell  : UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return vehicles.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SAVehicleTypesCVCell", for: indexPath) as! SAVehicleTypesCVCell
        let isSelected = selectedIndexes.contains(indexPath.item)
//        cell.backgroundColor = isSelected ? UIColor.systemBlue.withAlphaComponent(0.3) : UIColor.clear
        cell.configureCell(model: vehicles[indexPath.item], isSelected: isSelected)
        return cell
    }
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
////        if selectedIndexes.contains(indexPath.item) {
////            selectedIndexes.remove(indexPath.item)
////        } else {
////            selectedIndexes.insert(indexPath.item)
////        }
//        selectedIndexes.removeAll()
//        selectedIndexes.insert(indexPath.item)
//        
////        lbl_selectedCount.text = "\(selectedIndexes.count) Selected"
////        collectionView.reloadItems(at: [indexPath])
//        lbl_selectedCount.text = "1 Selected"
//        collectionView.reloadData()
//        let selectedVehicles = [vehicles[indexPath.item]]
////        let selectedVehicles = selectedIndexes.map { vehicles[$0] }
//        delegate?.didUpdateSelectedVehicles(selectedVehicles, in: self)
//    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if selectedIndexes.contains(indexPath.item) {
            // Deselect the same item
            selectedIndexes.remove(indexPath.item)
            lbl_selectedCount.text = "0 Selected"
            delegate?.didUpdateSelectedVehicles([], in: self)
        } else {
            // Select a new item
            selectedIndexes.removeAll()
            selectedIndexes.insert(indexPath.item)
            lbl_selectedCount.text = "1 Selected"
            let selectedVehicles = [vehicles[indexPath.item]]
            delegate?.didUpdateSelectedVehicles(selectedVehicles, in: self)
        }

        collectionView.reloadData()
    }
    }

extension SAAvailableVehiclesTVCell  : UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let availableWidth = collectionView.bounds.width
        let width = (availableWidth / 2) + 20
        let itemHeight: CGFloat = 10
        return CGSize(width: width, height: 300)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 6, bottom: 0, right: 16)
    }
}
