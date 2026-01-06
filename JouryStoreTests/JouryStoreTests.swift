//
//  JouryStoreTests.swift
//  JouryStoreTests
//
//  Created by Rozan Skaik on 2/7/21.
//  Copyright © 2021 Rozan Skaik. All rights reserved.
//

import XCTest
@testable import JouryStore

class JouryStoreTests: XCTestCase {
    
    var user: TUser?
    
    var response: Response?
    
    var cartId: Int?
    
    override func setUpWithError() throws {
        super.setUp()
        user = TUser()
        user?.email = UserProfile.sharedInstance.currentUser?.email
        user?.sPhone = UserProfile.sharedInstance.currentUser?.sPhone
    }
    override func tearDownWithError() throws {
        user = nil
        response = nil
        
        super.tearDown()
    }
    
    func testIsValidEmailAndMobile() {
        XCTAssertTrue(user?.email?.isValidEmail() ?? false,
                      "Invalid Email")
        XCTAssertTrue(user?.sPhone?.isValidMobileNo() ?? false,
                      "Invalid Phone")
    }
    func testLoginOperation() {
        let e = expectation(description: "Login")
        
        let request = UserRequest(.login(email: user?.email, password: "123456", remember_me: 0))
        
        RequestBuilder.request(request: request, success: { (response) in
            self.response = response
            e.fulfill()
        }) { (error) in
            XCTAssertEqual(self.response?.code ?? 0, 200, "Status code not 200")
        }
        wait(for: [e], timeout: 5)
        XCTAssertTrue(response?.success ?? true, "Login Fail")
        XCTAssertNotNil(response, "No response")
    }
    func testSearchResults() {
        let e = expectation(description: "Search Results")
        
        XCTAssertEqual(
            response?.products.count,
            nil,
            "Search Results should be empty before the response")
        
        let request = ProductRequest(.search(word: "Rose"))
        RequestBuilder.request(request: request, success: { (response) in
            self.response = response
            e.fulfill()
        }) { (error) in
            XCTAssertEqual(self.response?.code ?? 0, 200, "Status code not 200")
        }
        wait(for: [e], timeout: 5)
        
        XCTAssertEqual(response?.products.count, 4, "Didn't parse 4 items from response")
    }
    
    func testAddToCart() {
        let e = expectation(description: "Add To Cart")
        
        let request = CartRequest(.addCart)
        request.i_product_id = 15
        request.i_quantity = 1
        RequestBuilder.request(request: request, success: { (response) in
            self.response = response
            self.cartId = response.carts.first?.id
            e.fulfill()
        }) { (error) in
            XCTAssertEqual(self.response?.code ?? 0, 200, "Status code not 200")
        }
        wait(for: [e], timeout: 5)
        XCTAssertTrue(response?.success ?? true, "Add To Cart Fail")
        XCTAssertNotNil(response, "No response")
    }
    
    func testCompleteTheOrder() {
        let e = expectation(description: "Order")
        
        let request = OrderRequest(.addOrder(s_order_type: "1" //store
            , s_name: UserProfile.sharedInstance.currentUser?.name, s_phone: UserProfile.sharedInstance.currentUser?.sPhone, s_address: UserProfile.sharedInstance.currentUser?.sAddress, s_note: "test", dt_date: "2021-07-24", t_time: "12:00:00", i_total: 30, s_store_address: "AddressStore".localize_, i_cart_id: cartId))
        
        RequestBuilder.request(request: request, success: { (response) in
            self.response = response
            e.fulfill()
        }) { (error) in
            XCTAssertEqual(self.response?.code ?? 0, 200, "Status code not 200")
        }
        wait(for: [e], timeout: 5)
        XCTAssertTrue(response?.success ?? true, "create order Fail")
        XCTAssertNotNil(response, "No response")
    }
    func testEditProfile() {
        let e = expectation(description: "Edit Profile")
        
        let request = UserRequest(.editProfile(name: UserProfile.sharedInstance.currentUser?.name ?? "", email: UserProfile.sharedInstance.currentUser?.email ?? "", s_phone: UserProfile.sharedInstance.currentUser?.sPhone ?? "", s_image: UIImage(), s_address: UserProfile.sharedInstance.currentUser?.sAddress))
        
        RequestBuilder.request(request: request, success: { (response) in
            self.response = response
            e.fulfill()
        }) { (error) in
            XCTAssertEqual(self.response?.code ?? 0, 200, "Status code not 200")
        }
        wait(for: [e], timeout: 5)
        XCTAssertTrue(response?.success ?? true, "create edit profile Fail")
        XCTAssertNotNil(response, "No response")
    }
    func testPerformanceExample() throws {
        self.measure {
        }
    }
    
    
}
