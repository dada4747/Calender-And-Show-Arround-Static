//
//  SAVerticalRouteCVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 15/05/25.
//

import UIKit

class SAVerticalRouteCVCell: UICollectionViewCell {
    @IBOutlet weak var lbl_route: UILabel!
    @IBOutlet weak var img_route: UIImageView!
    @IBOutlet weak var lbl_time: UILabel!
    @IBOutlet weak var arrowView: UIView!
    @IBOutlet weak var view_closeLeft: UIView!
    @IBOutlet weak var view_closeRight: UIView!
    var removeButtonTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        resetCloseViews()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        resetCloseViews()
    }
    
    private func resetCloseViews() {
        view_closeLeft.isHidden = true
        view_closeRight.isHidden = true
    }

    func configure(model: RouteModel, isMirrored: Bool = false){
        lbl_route.text = model.label
        img_route.image = UIImage(named: model.imageName ?? "ic_placeholder")
        lbl_time.text = model.hour

        let mirrorTransform = isMirrored ? CGAffineTransform(scaleX: -1, y: 1) : .identity
        lbl_route.transform = mirrorTransform
        img_route.transform = mirrorTransform
        lbl_time.transform = mirrorTransform

    }
    func configureCloseView(isMirrored: Bool = false){
        view_closeRight.isHidden = true
        view_closeLeft.isHidden = false
        if isMirrored{
            view_closeRight.isHidden = false
            view_closeLeft.isHidden = true
        }
    }
    @IBAction func removeBtnAction(_ sender: Any) {
        removeButtonTapped?()
    }
    
}
