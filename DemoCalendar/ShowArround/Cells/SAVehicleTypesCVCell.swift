//
//  SAVehicleTypesCVCell.swift
//  EasiTripBooking
//
//  Created by Nandu on 24/02/25.
//

import UIKit

class SAVehicleTypesCVCell: UICollectionViewCell {

    @IBOutlet weak var view_bg: CardViewWithShadow!
    @IBOutlet weak var view_service: CRView!
    @IBOutlet weak var lbl_name: UILabel!
    @IBOutlet weak var img_vehicle: UIImageView!
    let vibrantBlue = UIColor(red: 0/255, green: 94/255, blue: 237/255, alpha: 1.0)
    let softBlueWhite = UIColor(red: 249/255, green: 249/255, blue: 255/255, alpha: 1.0)
    let lightGrayBackground = UIColor(red: 250/255, green: 250/255, blue: 250/255, alpha: 1.0)
    let mediumGray = UIColor(red: 213/255, green: 213/255, blue: 213/255, alpha: 1.0)
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configureCell(model: RentalItem, isSelected: Bool) {
        lbl_name.text = model.name
        img_vehicle.image = UIImage(named: model.img)
        if isSelected {
            view_bg.hasShadow = true
            view_bg.borderColor = vibrantBlue
            view_bg.backgroundColor = softBlueWhite
            view_service.backgroundColor = .white
        } else {
            view_bg.hasShadow = false
            view_bg.backgroundColor = .white
            view_bg.borderColor = mediumGray
            view_service.backgroundColor = lightGrayBackground
        }

        view_bg.setNeedsLayout()
        view_bg.layoutIfNeeded()
    }
}
