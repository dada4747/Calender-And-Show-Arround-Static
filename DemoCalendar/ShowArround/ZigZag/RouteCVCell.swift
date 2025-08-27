//
//  RouteCVCell.swift
//  DemoCalendar
//
//  Created by Rahul on 13/05/25.
//

import UIKit
protocol RouteCVCellDelegate: AnyObject {
    func didTapRemove(at globalIndex: Int)}

class RouteCVCell: UICollectionViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var view_remove: UIView!
    var globalIndex: Int?
    weak var delegate: RouteCVCellDelegate?


    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    

    func configure(with imageName: String, name: String, indexPath: IndexPath, delegate: RouteCVCellDelegate, globalIndex: Int) {
        self.globalIndex = globalIndex
            self.delegate = delegate
            // Configure your cell's image and label here...
        imageView.image = UIImage(named: imageName) ?? UIImage(systemName: "ic_placeholder")
                    nameLabel.text = name

        }
    
    @IBAction func removeBtnAction(_ sender: Any) {
        guard let globalIndex = globalIndex else { return }
        delegate?.didTapRemove(at: globalIndex)
    }

}
