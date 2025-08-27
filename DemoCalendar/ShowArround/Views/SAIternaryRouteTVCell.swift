//
//  SAIternaryRouteTVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 26/05/25.
//

import UIKit

class SAIternaryRouteTVCell: UITableViewCell {

    @IBOutlet weak var img_route: CRImageView!
    @IBOutlet weak var lbl_loc_Type: UILabel!
    @IBOutlet weak var lbl_locName: UILabel!
    @IBOutlet weak var lbl_duration: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func configure(model: Item){
        self.img_route.image = UIImage(named: model.imageName ?? "ic_placeholder")
        self.lbl_loc_Type.text = model.type
        self.lbl_locName.text = model.name
        self.lbl_duration.text = "2/Hrs"
        
    }
}
