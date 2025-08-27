//
//  SAAvailableRetalCVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 21/05/25.
//

import UIKit

class SAAvailableRetalCVCell: UICollectionViewCell {

    @IBOutlet weak var lbl_title: UILabel!
    @IBOutlet weak var img: UIImageView!
    @IBOutlet weak var lbl_hrRate: UILabel!
    
    @IBOutlet weak var view_back: CardViewWithShadow!
    let lightPurpleWhite = UIColor(red: 249/255, green: 249/255, blue: 255/255, alpha: 1.0)
    let strongBlue = UIColor(red: 0/255, green: 94/255, blue: 237/255, alpha: 1.0)
    override func awakeFromNib() {
        super.awakeFromNib()

    }
    func configureCell(model : String, isSelected: Bool) {
        img.image = UIImage(named: model)
        lbl_title.text = model
        lbl_hrRate.text = "$12/hr"
        view_back.backgroundColor = isSelected ? lightPurpleWhite : .clear
        view_back.cornerRadius = isSelected ? 8 : 0
        view_back.borderWidth = isSelected ? 1 : 0
        view_back.borderColor = isSelected ? strongBlue : .clear
        view_back.hasShadow = isSelected
        view_back.setNeedsLayout()
        view_back.superview?.clipsToBounds = true
    }
}
