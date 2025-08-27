
//
import Foundation








func parseSeatMapJSON() -> [SeatMapData] {
    if let path = Bundle.main.path(forResource: "response2", ofType: "json") {
        do {
            let fileURL = URL(fileURLWithPath: path)
            let jsonData = try Data(contentsOf: fileURL)

            // ✅ Read JSON as an ordered dictionary
            if let jsonObject = try JSONSerialization.jsonObject(with: jsonData, options: []) as? [String: Any],
               let dataDict = jsonObject["data"] as? NSDictionary { // Use NSDictionary to preserve order
                let expectedKeys = ["onward", "return", "midway", "again"]

                var orderedSeatMapData: [SeatMapData] = []

                // ✅ Extract keys **in order** from NSDictionary
                let orderedKeys = dataDict.allKeys.compactMap { $0 as? String }
                orderedKeys.forEach({ item in
                    print(item)
                })

                for key in expectedKeys {
                    if let flightDataDict = dataDict[key] as? [String: Any] {
                        let flightData = FlightData(dictionary: flightDataDict)
                        orderedSeatMapData.append(SeatMapData(type: key, seatDetails: flightData.flightSeatLopa))
                    }
                }

                // ✅ Debugging output to verify correct order
                print("🛫 Ordered SeatMapData:")
                orderedSeatMapData.forEach { print("🗝️ \($0.type)") }

                return orderedSeatMapData
            }
        } catch {
            print("Error loading JSON file: \(error.localizedDescription)")
        }
    }
    return []
}




import UIKit

class FlightSeatSelectionViewController: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    @IBOutlet weak var toggleCollectionView: UICollectionView!
    @IBOutlet weak var seatCollectionView: UICollectionView!
    
    @IBOutlet weak var collectionViewHeightConstraint: NSLayoutConstraint!
    var seatMaps: [SeatMapData] = []
    var selectedIndex = 0
//    var currentSeats: [SeatDetails] = []
    var currentSeatsGrid: [[SeatDetails?]] = []
//    var selectedSeats: Set<String> = []
    var selectedSeatsDict: [String: Set<String>] = [:]
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Collection View Setup
        toggleCollectionView.delegate = self
        toggleCollectionView.dataSource = self
        seatCollectionView.delegate = self
        seatCollectionView.dataSource = self
//        toggleCollectionView.register(FlightTripCVCell.self, forCellWithReuseIdentifier: "FlightTripCVCell")
        toggleCollectionView.register(UINib(nibName: "FlightTripCVCell", bundle: nil), forCellWithReuseIdentifier: "FlightTripCVCell")
        seatCollectionView.register(UINib(nibName: "FlightSeatsCVCell", bundle: nil), forCellWithReuseIdentifier: "FlightSeatsCVCell")
//        seatCollectionView.register(SeatCell.self, forCellWithReuseIdentifier: "SeatCell")


        // Horizontal Layout for Toggle
        let toggleLayout = UICollectionViewFlowLayout()
        toggleLayout.scrollDirection = .horizontal
        toggleLayout.minimumLineSpacing = 10
        toggleCollectionView.collectionViewLayout = toggleLayout
        
        // Grid Layout for Seats
        let seatLayout = UICollectionViewFlowLayout()
        seatLayout.scrollDirection = .vertical
        seatLayout.minimumLineSpacing = 5
        seatLayout.minimumInteritemSpacing = 5
        seatCollectionView.collectionViewLayout = seatLayout

        // Setup Data
        setupSeatMaps()
    }
    func adjustCollectionViewHeight() {
//        let totalRows = ceil(Double(totalSeats) / Double(seatsPerRow)) // Calculate number of rows
//        let seatHeight: CGFloat = 40 // Adjust based on your seat size
//        let spacing: CGFloat = 10 // Vertical spacing between rows
//
//        let totalHeight = (totalRows * seatHeight) + ((totalRows - 1) * spacing)
        seatCollectionView.layoutIfNeeded()  // Force layout update
        print( seatCollectionView.contentSize.height)
        collectionViewHeightConstraint.constant = seatCollectionView.contentSize.height >= 600 ? seatCollectionView.contentSize.height : 600
        view.layoutIfNeeded()  // Apply the height change

//        collectionViewHeightConstraint.constant = totalHeight
        view.layoutIfNeeded()  // Apply the changes
    }
    // MARK: - Setup Seat Data
    func setupSeatMaps() {
        seatMaps = parseSeatMapJSON()
        seatMaps.forEach { print("Final SeatMapData Order:", $0.type) }
        toggleCollectionView.reloadData()
//        updateSeatLayout(for: seatMaps[selectedIndex].seatDetails)
        updateSeatLayout(for: seatMaps[selectedIndex].seatDetails!, spaceIndex: Int(seatMaps[selectedIndex].seatDetails!.space) ?? 3)
        adjustCollectionViewHeight()

    }

    // MARK: - UICollectionView DataSource
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == toggleCollectionView {
            return seatMaps.count
        } else {
            let columns = Array(seatMaps[selectedIndex].seatDetails!.columns).map { String($0) }
            return columns.count + (Int(seatMaps[selectedIndex].seatDetails!.space) != nil && Int(seatMaps[selectedIndex].seatDetails!.space)! < columns.count ? 1 : 0)
            //        return columns.count + (spaceIndex != nil && spaceIndex! < columns.count ? 1 : 0)

        }
    }
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        if collectionView == seatCollectionView {
            return Int(seatMaps[selectedIndex].seatDetails!.rows)!
        }
        else{
            return 1
        }
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == toggleCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FlightTripCVCell", for: indexPath) as? FlightTripCVCell
            let seatMap = seatMaps[indexPath.item] // Maintains JSON order
            cell?.configure(with: seatMap.type, isSelected: selectedIndex == indexPath.row)
                                
//            cell?.configure(with: seatMaps[indexPath.item].type, isSelected: selectedIndex == indexPath.row)
            return cell!
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "FlightSeatsCVCell", for: indexPath) as? FlightSeatsCVCell
            let actualIndex = indexPath.item
            if let spaceIdx = Int(seatMaps[selectedIndex].seatDetails!.space), actualIndex == spaceIdx {
                print(seatMaps[selectedIndex].seatDetails!.seats)
                cell?.configureAsSpace()
                    }
            else {
                
                let adjustedIndex = actualIndex > (Int(seatMaps[selectedIndex].seatDetails!.space)  ?? -1) ? actualIndex - 1 : actualIndex
                let row = indexPath.section + 1
                let columns = Array(seatMaps[selectedIndex].seatDetails!.columns).map { String($0) }

                let column = columns[adjustedIndex]
                let seatKey = "\(row)\(column)"
//                if let seat = seatMaps[selectedIndex].seatDetails?.seats[seatKey] {
//                    let isSelected = selectedSeats.contains(seatKey)
//                    cell?.configureWithSeat(seatKey: seatKey, seat: seat, isSelected: isSelected)
//                } else {
//                    cell?.configureAsEmpty()
//                }
                
                let currentTrip = seatMaps[selectedIndex].type // Unique trip identifier
                if let seat = seatMaps[selectedIndex].seatDetails?.seats[seatKey] {
                    let isSelected = selectedSeatsDict[currentTrip]?.contains(seatKey) == true
                    cell?.configureWithSeat(seatKey: seatKey, seat: seat, isSelected: isSelected)
                } else {
                    cell?.configureAsEmpty()
                }
            }
            return cell!
        }
    }

    // MARK: - UICollectionView Delegate
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == toggleCollectionView {
            selectedIndex = indexPath.row
            collectionView.reloadData()
            updateSeatLayout(for: seatMaps[selectedIndex].seatDetails!, spaceIndex: Int(seatMaps[selectedIndex].seatDetails!.space) ?? 3)
        }  else {
            let actualIndex = indexPath.item
            let currentTrip = seatMaps[selectedIndex].type // Unique trip identifier
            guard let seatDetails = seatMaps[selectedIndex].seatDetails else { return }
            
            if let spaceIdx = Int(seatDetails.space), actualIndex == spaceIdx {
                return  // Ignore space
            }
            
            let adjustedIndex = actualIndex > (Int(seatDetails.space) ?? -1) ? actualIndex - 1 : actualIndex
            let row = indexPath.section + 1
            let columns = Array(seatDetails.columns).map { String($0) }
            
            guard adjustedIndex < columns.count else { return }
            
            let column = columns[adjustedIndex]
            let seatKey = "\(row)\(column)"
            
            if seatDetails.seats[seatKey] != nil {
                if selectedSeatsDict[currentTrip]?.contains(seatKey) == true {
                    selectedSeatsDict[currentTrip]?.remove(seatKey)  // Deselect seat
                } else {
                    if selectedSeatsDict[currentTrip] == nil {
                        selectedSeatsDict[currentTrip] = Set<String>()
                    }
                    selectedSeatsDict[currentTrip]?.insert(seatKey)  // Select seat
                }
                
                collectionView.reloadItems(at: [indexPath]) // Refresh the seat cell
            }
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == seatCollectionView {
            let totalWidth = collectionView.frame.width - 0
            let model = seatMaps[selectedIndex].seatDetails
            let columns = Array(seatMaps[selectedIndex].seatDetails!.columns).map { String($0) }
            let itemWidth = totalWidth / CGFloat((columns.count + 1) + (Int(model!.space) != nil ? 1 : 0))
            return CGSize(width: itemWidth, height: 50)
            
        }else{
            return CGSize(width: 120, height: 50)
        }
    }
    // MARK: - Update Seat Layout
//    func updateSeatLayout(for seatData: FlightSeatLopa) {
//        currentSeats = Array(seatData.seats.values)
//        seatCollectionView.reloadData()
//    }
    func updateSeatLayout(for seatData: FlightSeatLopa, spaceIndex: Int) {
        let columns = Int(seatData.columns) ?? 6
        let rows = Int(seatData.rows) ?? 30
        var seatGrid: [[SeatDetails?]] = Array(repeating: Array(repeating: nil, count: columns), count: rows)

        // Populate seats in the grid while inserting empty spaces at spaceIndex
        for (key, seat) in seatData.seats {
            if let row = key.first?.asciiValue, let col = key.last?.wholeNumberValue {
                let rowIndex = Int(row) - 65 // Convert 'A' -> 0, 'B' -> 1, etc.
                let colIndex = col - 1
                if colIndex == spaceIndex { continue } // Skip adding a seat in space column
                seatGrid[rowIndex][colIndex] = seat
            }
        }

        self.currentSeatsGrid = seatGrid
        seatCollectionView.reloadData()
        adjustCollectionViewHeight()

    }
}
extension FlightSeatSelectionViewController {
    // MARK: UICollectionView Layout
    
//    }
}
import Foundation

// MARK: - SeatMapResponse
struct SeatMapResponse {
    var data: [String: FlightData] = [:]

    init(dictionary: [String: Any]) {
        if let dataDict = dictionary["data"] as? [String: Any] {
            for (key, value) in dataDict {
                if let flightDataDict = value as? [String: Any] {
                    data[key] = FlightData(dictionary: flightDataDict)
                }
            }
        }
    }
}

// MARK: - FlightData
struct FlightData {
    var status: Int = 0
    var message: String = ""
    var flightSeatLopa: FlightSeatLopa?

    init(dictionary: [String: Any]) {
        if let statusValue = dictionary["status"] as? Int {
            self.status = statusValue
        }
        if let messageValue = dictionary["message"] as? String {
            self.message = messageValue
        }
        if let flightSeatLopaDict = dictionary["FlightSeatLopa"] as? [String: Any] {
            self.flightSeatLopa = FlightSeatLopa(dictionary: flightSeatLopaDict)
        }
    }
}

// MARK: - FlightSeatLopa
struct FlightSeatLopa {
    var columns: String = ""
    var rows: String = ""
    var space: String = ""
    var seats: [String: SeatDetails] = [:]
    var lopaToken: String = ""

    init(dictionary: [String: Any]) {
        if let columnsValue = dictionary["Coulmns"] as? String {
            self.columns = columnsValue
        }
        if let rowsValue = dictionary["Rows"] as? String {
            self.rows = rowsValue
        }
        if let spaceValue = dictionary["Space"] as? String {
            self.space = spaceValue
        }
        if let lopaTokenValue = dictionary["LopaToken"] as? String {
            self.lopaToken = lopaTokenValue
        }
        if let seatsDict = dictionary["Seats"] as? [String: Any] {
            for (key, value) in seatsDict {
                if let seatDetailsDict = value as? [String: Any] {
                    seats[key] = SeatDetails(dictionary: seatDetailsDict)
                }
            }
        }
    }
}

// MARK: - SeatDetails
struct SeatDetails {
    var flag: String = ""
    var seatPrice: Int = 0
    var emgFlag: String = ""

    init(dictionary: [String: Any]) {
        if let flagValue = dictionary["FLAG"] as? String {
            self.flag = flagValue
        }
        if let seatPriceValue = dictionary["SeatPrice"] as? Int {
            self.seatPrice = seatPriceValue
        }
        if let emgFlagValue = dictionary["EmgFlag"] as? String {
            self.emgFlag = emgFlagValue
        }
    }
}

// MARK: - SeatMapData
struct SeatMapData {
    var type: String = ""
    var seatDetails: FlightSeatLopa?

    init(type: String, seatDetails: FlightSeatLopa?) {
        self.type = type
        self.seatDetails = seatDetails
    }
}
