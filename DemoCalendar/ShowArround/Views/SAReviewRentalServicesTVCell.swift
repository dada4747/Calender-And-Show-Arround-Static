//
//  SAReviewRentalServicesTVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 26/05/25.
//

import UIKit

class SAReviewRentalServicesTVCell: UITableViewCell {

    @IBOutlet weak var img_item: CRImageView!
    @IBOutlet weak var lbl_name: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func configureCell(model: RentalItem) {
        img_item.image = UIImage(named: model.img)
        lbl_name.text = model.name
    }
    
}
