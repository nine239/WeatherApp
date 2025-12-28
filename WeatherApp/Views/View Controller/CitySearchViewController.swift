//
//  CitySearchViewController.swift
//  WeatherApp
//
//  Created by Nguyen Tuan Vinh on 23/12/25.
//

import Foundation
import UIKit
import Combine

class CitySearchViewController : UIViewController, UISearchResultsUpdating{
    
    let searchController : UISearchController?
    let resultsController = SearchResultController()
    var cancellables = Set<AnyCancellable>()
    
    func loadAllCities(){
        DispatchQueue.global(qos: .userInitiated).async {
            guard let url = Bundle.main.url(forResource: "city_list", withExtension: "json") else {
                return
            }
            
            do{
                let data = try Data(contentsOf: url)
                let cities = try JSONDecoder().decode([City].self, from: data)
                
                DispatchQueue.main.async{
                    self.resultsController.allCities = cities
                    print(self.resultsController.allCities.count)
                }
            }
            catch{
                print("Load city failed : ", error)
            }
        }
    }
    
    init() {
        searchController = UISearchController(searchResultsController: resultsController)
        super.init(nibName: nil, bundle: nil)
        self.navigationController?.navigationBar.tintColor = .black
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        definesPresentationContext = true
        view.backgroundColor = .white
        setupSearchController()
        loadAllCities()
        bindPopWhenCitySelected()
        print(resultsController.allCities.count)
    }
    
    func setupSearchController(){
        
        guard let searchController = searchController else {
            return
        }
        
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.backgroundColor = .lightGray
        searchController.searchBar.searchTextField.backgroundColor = .white
        searchController.searchBar.searchTextField.textColor = .black
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
    }
    
    
    func updateSearchResults(for searchController: UISearchController) {
        guard let text = searchController.searchBar.text else{
            return
        }
        
        if text.isEmpty{
            self.resultsController.filteredCities = []
            self.resultsController.tableView.reloadData()
        }
        else{
            let lowercaseText = text.lowercased()
            self.resultsController.filteredCities = self.resultsController.allCities.filter({ $0.name.lowercased().hasPrefix(lowercaseText)
            }).prefix(15).map({ $0 })
            print("Filtered city : \(self.resultsController.filteredCities.count)")
        }
        
        resultsController.tableView.reloadData()
    }
    
    func bindPopWhenCitySelected(){
        resultsController.searchResultVM.$city.dropFirst()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self = self else {
                    return
                }
                self.navigationController?.popViewController(animated: true)
            }
            .store(in: &cancellables)
    }
    
}
