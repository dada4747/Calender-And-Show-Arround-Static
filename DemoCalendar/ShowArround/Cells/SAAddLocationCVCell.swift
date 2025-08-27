//
//  SAAddLocationCVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 16/05/25.
//

import UIKit

protocol SAAddLocationCVCellDelegate: AnyObject {
    func didTapAddPlace()
}

class SAAddLocationCVCell: UICollectionViewCell {

    weak var delegate: SAAddLocationCVCellDelegate?

    @IBOutlet weak var lbl_addlocation: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    func configure(isMirrored: Bool = false){
        let mirrorTransform = isMirrored ? CGAffineTransform(scaleX: -1, y: 1) : .identity
        lbl_addlocation.transform = mirrorTransform

    }

    @IBAction func btnAddPlaceAction(_ sender: Any) {
        delegate?.didTapAddPlace()
    }
}
