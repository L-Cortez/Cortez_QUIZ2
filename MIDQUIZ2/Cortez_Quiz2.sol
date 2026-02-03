// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Lastname_Quiz2 {

    // Full name stored as state metadata
    string public fullName;

    constructor(string memory _fullName) {
        fullName = _fullName;
    }

    function extractAndHash(
        string memory barangay,
        string memory city,
        string memory province,
        string memory country
    )
        public
        pure
        returns (
            string memory barangayPart,
            string memory cityPart,
            string memory provincePart,
            string memory countryPart,
            string memory combined,
            bytes32 hashEncode,
            bytes32 hashEncodePacked
        )
    {
        bytes memory bBarangay = bytes(barangay);
        bytes memory bCity = bytes(city);
        bytes memory bProvince = bytes(province);
        bytes memory bCountry = bytes(country);

        require(bBarangay.length >= 2, "Barangay too short");
        require(bCity.length >= 2, "City too short");
        require(bProvince.length >= 2, "Province too short");
        require(bCountry.length >= 2, "Country too short");

        // Extract first 2 characters
        barangayPart = string(abi.encodePacked(bBarangay[0], bBarangay[1]));
        cityPart = string(abi.encodePacked(bCity[0], bCity[1]));

        // Extract last 2 characters
        provincePart = string(
            abi.encodePacked(
                bProvince[bProvince.length - 2],
                bProvince[bProvince.length - 1]
            )
        );

        countryPart = string(
            abi.encodePacked(
                bCountry[bCountry.length - 2],
                bCountry[bCountry.length - 1]
            )
        );

        // Concatenate extracted values
        combined = string(
            abi.encodePacked(
                barangayPart,
                cityPart,
                provincePart,
                countryPart
            )
        );

        // Hash generation
        hashEncode = keccak256(
            abi.encode(
                barangayPart,
                cityPart,
                provincePart,
                countryPart
            )
        );

        hashEncodePacked = keccak256(
            abi.encodePacked(
                barangayPart,
                cityPart,
                provincePart,
                countryPart
            )
        );
    }
}
