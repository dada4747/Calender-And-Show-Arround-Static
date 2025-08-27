//
//  FlightSeatsCVCell.swift
//  MTM
//
//  Created by Nandu on 19/07/23.
//

import UIKit

class FlightSeatsCVCell: UICollectionViewCell {
    
    @IBOutlet weak var img_seats: UIImageView!
    @IBOutlet weak var lbl_seatNo: UILabel!
    @IBOutlet weak var bg_view: UIView!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    func configureWithSeat(seatKey: String, seat: SeatDetails, isSelected: Bool) {
        lbl_seatNo.text = seatKey
//        bg_view.isHidden = false
        lbl_seatNo.textColor = UIColor.black
        let seatAvailability = seat.flag == "AVA"
        if seatAvailability {
            lbl_seatNo.text = ""
            if isSelected {
//                backgroundColor = UIColor.blue
               img_seats.image = UIImage.init(named: "ic_seat_selected")

            } else {
//                backgroundColor = UIColor.gray
                lbl_seatNo.text = seatKey

                img_seats.image = UIImage.init(named: "ic_seat_available")

            }

        }else{
            img_seats.image = UIImage.init(named: "ic_seat_unavailable")

        }

        
    }
    
    func configureAsSpace() {
        lbl_seatNo.text = ""
        contentView.backgroundColor = UIColor.clear
        contentView.layer.borderWidth = 0
        bg_view.backgroundColor = .white
        lbl_seatNo.textColor = .black
        bg_view.isHidden = true

        
    }
    
    func configureAsEmpty() {
        lbl_seatNo.text = "-"
        contentView.backgroundColor = UIColor.lightGray
    }
//    func configureWithEsitrip(seat: Seat, isSelected: Bool){
//        if seat.isPlaceholder {
//            lbl_seatNo.text = "qwer"
//            contentView.backgroundColor = UIColor.clear
//            contentView.layer.borderWidth = 0
//            bg_view.backgroundColor = .white
//            lbl_seatNo.textColor = .black
//            bg_view.isHidden = true
//        } else {
//            bg_view.isHidden = false
//            lbl_seatNo.textColor = UIColor.black
//
//            self.lbl_seatNo.text = ""
//            
//            if seat.availablityType == 0 {
//                img_seats.image = UIImage.init(named: "ic_seat_unavailable")
//            }else{
//                if isSelected {
//                   img_seats.image = UIImage.init(named: "ic_seat_selected")
//                } else {
//                    lbl_seatNo.text = seat.seatNumber
//                    img_seats.image = UIImage.init(named: "ic_seat_available")
//                }
//            }
//
//
//        }
//    }
    func configureWith(seat: Seat, isSelected: Bool) {
        switch seat.availablityType {
        case -1:
            self.lbl_seatNo.text = ""
            img_seats.image = UIImage(named: "")
            self.isUserInteractionEnabled = false
        case 0:
            self.lbl_seatNo.text = ""
            img_seats.image = UIImage(named: "ic_seat_unavailable")
            self.isUserInteractionEnabled = false
        case 1:
            img_seats.image = isSelected ?  UIImage(named: "ic_seat_selected") : UIImage(named: "ic_seat_available")
            lbl_seatNo.text = isSelected ?  "" :  seat.seatNumber
            self.isUserInteractionEnabled = true
        default:
            break
        }
    }
}

