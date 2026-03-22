pragma solidity >=0.4.21 <0.7.0;

contract LandRegistry {
    struct Land {
        uint id;
        string location;
        string ownerName;
        bool registered;
    }

    mapping(uint => Land) public lands;

    function registerLand(uint _id, string memory _location, string memory _ownerName) public {
        require(!lands[_id].registered, "Land already registered!");
        lands[_id] = Land(_id, _location, _ownerName, true);
    }

    function getLand(uint _id) public view returns (string memory, string memory) {
        require(lands[_id].registered, "Land not found!");
        return (lands[_id].location, lands[_id].ownerName);
    }

    function transferOwnership(uint _id, string memory _newOwner) public {
        require(lands[_id].registered, "Land not found!");
        lands[_id].ownerName = _newOwner;
    }
}