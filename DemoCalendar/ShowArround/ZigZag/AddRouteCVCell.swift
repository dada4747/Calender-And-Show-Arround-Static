//
//  AddRouteCVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 27/05/25.
//

import UIKit

class AddRouteCVCell: UICollectionViewCell {
    weak var delegate: SAAddLocationCVCellDelegate?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    @IBAction func btnAddPlaceAction(_ sender: Any) {
        delegate?.didTapAddPlace()
    }
}
