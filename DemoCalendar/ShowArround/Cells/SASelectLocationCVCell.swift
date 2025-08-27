//
//  SASelectLocationCVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 19/05/25.
//

import UIKit

class SASelectLocationCVCell: UICollectionViewCell {

    @IBOutlet weak var lbl_label: UILabel!
    @IBOutlet weak var view_background: CRView!
    @IBOutlet weak var view_selection: UIView!
    let customColor = UIColor(red: 255/255, green: 173/255, blue: 75/255, alpha: 1.0)
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        contentView.frame = bounds
    }
    func configureCell(model : Item, isSelected: Bool) {
        lbl_label.text = model.name
        view_selection.isHidden = !isSelected
        view_background.backgroundColor = isSelected ? customColor : .clear
    }
}
