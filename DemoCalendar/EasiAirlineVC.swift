//
//  EasiAirlineVC.swift
//  DemoCalendar
//
//  Created by Rahul on 17/04/25.
//

import UIKit

struct Seat {
    let airlineCode: String
    let flightNumber: String
    let origin: String
    let destination: String
    var availablityType: Int = -1
    let rowNumber: Int
    let price: Double
    let seatNumber: String
    let seatId: String
    let journeyType: String

    init(from dict: [String: Any]) {
        if let value = dict["AirlineCode"] as? String {
            airlineCode = value
        } else {
            airlineCode = ""
        }

        if let value = dict["FlightNumber"] as? String {
            flightNumber = value
        } else {
            flightNumber = ""
        }

        if let value = dict["Origin"] as? String {
            origin = value
        } else {
            origin = ""
        }

        if let value = dict["Destination"] as? String {
            destination = value
        } else {
            destination = ""
        }

        if let value = dict["AvailablityType"] as? Int {
            availablityType = value
        } else {
            availablityType = -1
        }

        if let value = dict["RowNumber"] as? Int {
            rowNumber = value
        } else {
            rowNumber = 0
        }

        if let value = dict["Price"] as? Double {
            price = value
        } else if let priceString = dict["Price"] as? String, let doubleVal = Double(priceString) {
            price = doubleVal
        } else {
            price = 0.0
        }

        if let value = dict["SeatNumber"] as? String {
            seatNumber = value
        } else {
            seatNumber = ""
        }

        if let value = dict["SeatId"] as? String {
            seatId = value
        } else {
            seatId = ""
        }

        if let value = dict["JourneyType"] as? String {
            journeyType = value
        } else {
            journeyType = ""
        }
    }
}
extension Seat {
    static func emptySeat() -> Seat {
        return Seat(from: [
            "AirlineCode": "",
            "FlightNumber": "",
            "Origin": "",
            "Destination": "",
            "AvailablityType": -1, // use -1 for identifying empty
            "RowNumber": 0,
            "Price": 0.0,
            "SeatNumber": "",
            "SeatId": "",
            "JourneyType": ""
        ])
    }

    var isPlaceholder: Bool {
        return availablityType == -1
    }
}

class EasiAirlineVC: UIViewController {
    
    @IBOutlet weak var flightsCollectionView: UICollectionView!
    @IBOutlet weak var seatsCollectionView: UICollectionView!
    
    var allFlights: [[[Seat]]] = []   // Full nested seat structure
    var selectedFlightIndex = 0       // Index for selected flight
    // Key: Flight Index, Value: Set of selected seat IDs
    var selectedSeatsMap: [Int: Set<String>] = [:]
    override func viewDidLoad() {
        super.viewDidLoad()
        loadJSON()
        
        flightsCollectionView.delegate = self
        flightsCollectionView.dataSource = self
        seatsCollectionView.delegate = self
        seatsCollectionView.dataSource = self
        flightsCollectionView.register(UINib(nibName: "FlightTripCVCell", bundle: nil), forCellWithReuseIdentifier: "FlightTripCVCell")
        seatsCollectionView.register(UINib(nibName: "FlightSeatsCVCell", bundle: nil), forCellWithReuseIdentifier: "FlightSeatsCVCell")
        let toggleLayout = UICollectionViewFlowLayout()
        toggleLayout.scrollDirection = .horizontal
        toggleLayout.minimumLineSpacing = 10
        flightsCollectionView.collectionViewLayout = toggleLayout
        
        // Grid Layout for Seats
//        let seatLayout = UICollectionViewFlowLayout()
//        seatLayout.scrollDirection = .vertical
//        seatLayout.minimumLineSpacing = 5
//        seatLayout.minimumInteritemSpacing = 5
//        seatsCollectionView.collectionViewLayout = seatLayout
        let seatLayout = UICollectionViewFlowLayout()
        seatLayout.scrollDirection = .vertical
        seatLayout.minimumLineSpacing = 10
        seatLayout.minimumInteritemSpacing = 10
        seatsCollectionView.collectionViewLayout = seatLayout

    }

    func loadJSON() {
        if let path = Bundle.main.path(forResource: "easitrip", ofType: "json"),
           let data = try? Data(contentsOf: URL(fileURLWithPath: path)) {
            do {
                let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
                if let seatData = json?["data"] as? [String: Any],
                   let extraServices = seatData["extra_services"] as? [String: Any],
                   let details = extraServices["ExtraServiceDetails"] as? [String: Any],
                   let seatArray = details["Seat"] as? [[[Any]]] {
                    
                    self.allFlights = seatArray.map { flight in
                        // Determine the max number of columns in this flight
                        let maxColumns = flight.map { $0.count }.max() ?? 0

                        return flight.map { row in
                            // Convert Any → Seat
                            let seatRow = row.compactMap { seatItem -> Seat in
                                if let seatDict = seatItem as? [String: Any] {
                                    return Seat(from: seatDict)
                                } else {
                                    return Seat.emptySeat() // fallback
                                }
                            }

                            // Pad row to max columns
                            var paddedRow = seatRow
                            if paddedRow.count < maxColumns {
                                let diff = maxColumns - paddedRow.count
                                paddedRow.append(contentsOf: Array(repeating: Seat.emptySeat(), count: diff))
                            }

                            // Insert aisle (empty seat) in the middle
                            let middleIndex = maxColumns / 2
                            paddedRow.insert(Seat.emptySeat(), at: middleIndex)

                            return paddedRow
                        }
                    }

                    self.flightsCollectionView.reloadData()
                    self.seatsCollectionView.reloadData()
                }
            } catch {
                print("JSON parsing error: \(error)")
            }
        }
    }
    
}
extension EasiAirlineVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        if collectionView == flightsCollectionView {
            return 1
        } else {
            guard selectedFlightIndex >= 0 && selectedFlightIndex < allFlights.count else {
                return 0
            }
            return allFlights[selectedFlightIndex].count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == flightsCollectionView {
            return allFlights.count
        } else {
            let row = allFlights[selectedFlightIndex][section]
            return row.count

        }
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == flightsCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FlightTripCVCell", for: indexPath) as? FlightTripCVCell
            cell?.backgroundColor = .systemBlue
            let model = allFlights[indexPath.item].first?.first
            cell?.lbl_cityCode.text = "\(model?.origin ?? "") - \(model?.destination ?? "") (\(model?.airlineCode ?? ""), \(model?.flightNumber ?? ""))"
            return cell!
            
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FlightSeatsCVCell", for: indexPath) as? FlightSeatsCVCell
            let seat = allFlights[selectedFlightIndex][indexPath.section][indexPath.item]
//            let seat = allFlights[selected    let seatId = seat.seatNumber
            let seatId = seat.seatNumber
            let isSelected = selectedSeatsMap[selectedFlightIndex]?.contains(seatId) ?? false

//                cell?.configureWithEsitrip(s eat: seat, isSelected: false)
            cell?.configureWith(seat: seat, isSelected: isSelected)
            return cell!
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == flightsCollectionView {
            print("Tapped seat at index: \(indexPath.row)")

            selectedFlightIndex = indexPath.row
            seatsCollectionView.reloadData()
        }else{
            var seat = allFlights[selectedFlightIndex][indexPath.section][indexPath.item]

                guard seat.availablityType == 1 else {
                    // Not selectable
                    return
                }

                // Create entry if needed
                if selectedSeatsMap[selectedFlightIndex] == nil {
                    selectedSeatsMap[selectedFlightIndex] = []
                }

                let seatId = seat.seatNumber // or seat.seatId if unique

                if selectedSeatsMap[selectedFlightIndex]!.contains(seatId) {
                    selectedSeatsMap[selectedFlightIndex]!.remove(seatId)
                } else {
                    selectedSeatsMap[selectedFlightIndex]!.insert(seatId)
                }

                collectionView.reloadItems(at: [indexPath])
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == seatsCollectionView {
            let seat = allFlights[selectedFlightIndex][indexPath.section][indexPath.item]
                    
                    if seat.isPlaceholder {
                        return CGSize(width: 20, height: 50) // smaller width for aisle space
                    } else {
                        let totalWidth = collectionView.frame.width - 60
                        print(allFlights[selectedFlightIndex][indexPath.section].count)
                        let itemWidth = (Float(totalWidth) / Float(allFlights[selectedFlightIndex][indexPath.section].count))
                        return CGSize(width: Int(itemWidth), height: 50)
                    }
        }else{
            return CGSize(width: 120, height: 50)
        }
    }
}

//func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//    let actualIndex = indexPath.item
//    let selectedTrip = seatMaps[selectedIndex]
//    guard let seatDetails = selectedTrip.seatDetails else { return }
//
//    // Check if this index is the space (aisle)
//    if let spaceIdx = Int(seatDetails.space), actualIndex == spaceIdx {
//        print("🪑 Aisle space - not a seat")
//        return
//    }
//
//    // Calculate adjusted index (skip aisle space)
//    let adjustedIndex = actualIndex > (Int(seatDetails.space) ?? -1) ? actualIndex - 1 : actualIndex
//    let rowNumber = indexPath.section + 1
//    let columns = Array(seatDetails.columns).map { String($0) }
//
//    guard adjustedIndex < columns.count else { return }
//    let column = columns[adjustedIndex]
//    let seatKey = "\(rowNumber)\(column)"
//    
//    guard let seatInfo = seatDetails.seats[seatKey] else {
//        print("🚫 No seat info for key: \(seatKey)")
//        return
//    }
//
//    let currentTripKey = selectedTrip.type
//    var selectedSeats = selectedSeatsDict[currentTripKey] ?? Set<String>()
//    let maxSelectable = DPassengerModel.allPassengerArray.count
//
//    if selectedSeats.contains(seatKey) {
//        // 🔄 Deselect seat
//        selectedSeats.remove(seatKey)
//        selectedSeatsDict[currentTripKey] = selectedSeats
//
//        for i in 0..<DPassengerModel.allPassengerArray.count {
//            var passenger = DPassengerModel.allPassengerArray[i]
//            if passenger.seatsArray[selectedIndex]["seatKey"] as? String == seatKey {
//                passenger.seatsArray[selectedIndex] = [:]
//                DPassengerModel.allPassengerArray[i] = passenger
//            }
//        }
//    } else {
//        // ✅ Select seat (if under limit)
//        if selectedSeats.count < maxSelectable {
//            selectedSeats.insert(seatKey)
//            selectedSeatsDict[currentTripKey] = selectedSeats
//
//            for i in 0..<DPassengerModel.allPassengerArray.count {
//                var passenger = DPassengerModel.allPassengerArray[i]
//                if passenger.seatsArray[selectedIndex].isEmpty {
//                    passenger.seatsArray[selectedIndex] = [
//                        "SeatCode": seatKey,
//                        "seatKey": seatKey,
//                        "seatPrice": "\(seatInfo.seatPrice ?? 0)"
//                    ]
//                    DPassengerModel.allPassengerArray[i] = passenger
//                    break
//                }
//            }
//        } else {
//            print("🚨 Cannot select more than \(maxSelectable) seats!")
//            self.view.makeToast(message: "🚨 Cannot select more than \(maxSelectable) seats!")
//        }
//    }
//
//    DispatchQueue.main.async {
//        collectionView.reloadItems(at: [indexPath])
//    }
//}


//func getSeatKey(for indexPath: IndexPath, with seatDetails: SeatDetails) -> String? { ... }
//func assignSeat(_ seatKey: String, price: Double) { ... }
//func unassignSeat(_ seatKey: String) { ... }
