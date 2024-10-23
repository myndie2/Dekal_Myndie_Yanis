import XCTest
@testable import CarteMethodsTests

final class CarteMethodsTests : XCTestCase{
    func CarteTestMelange(){
        var inputOne = Carte(in:10)
        var inputTwo = Carte(in:8)
        var expectedOutput = comparaison.SUPERIEUR
        XCTAssertEqual(inputOne.comparerCarte(inputTwo),expectedOutput)
    }
}