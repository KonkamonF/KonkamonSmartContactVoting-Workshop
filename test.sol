// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleVoting {
    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    mapping(uint => Candidate) public candidates;
    mapping(address => bool) public hasVoted;
    uint public candidatesCount;

    constructor() {
        addCandidate("Alice");
        addCandidate("Bob");
        addCandidate("Charlie");
    }

    function addCandidate(string memory _name) private {
        candidatesCount++;
        candidates[candidatesCount] = Candidate(candidatesCount, _name, 0);
    }

    function vote(uint _candidateId) public {
        require(!hasVoted[msg.sender], "You have already voted.");
        require(_candidateId > 0 && _candidateId <= candidatesCount, "Invalid candidate.");

        hasVoted[msg.sender] = true;
        candidates[_candidateId].voteCount++;
    }

    // Logic to handle ties by returning an array of all top candidates
    function getWinners() public view returns (string[] memory) {
        uint highestVotes = 0;
        uint winnerCount = 0;

        // Step 1: Find the highest vote count
        for (uint i = 1; i <= candidatesCount; i++) {
            if (candidates[i].voteCount > highestVotes) {
                highestVotes = candidates[i].voteCount;
            }
        }

        // Step 2: Count how many candidates have that highest count (for array sizing)
        for (uint i = 1; i <= candidatesCount; i++) {
            if (candidates[i].voteCount == highestVotes && highestVotes > 0) {
                winnerCount++;
            }
        }

        // Step 3: Populate the winners array
        string[] memory result = new string[](winnerCount);
        uint currentIndex = 0;
        for (uint i = 1; i <= candidatesCount; i++) {
            if (candidates[i].voteCount == highestVotes && highestVotes > 0) {
                result[currentIndex] = candidates[i].name;
                currentIndex++;
            }
        }

        return result;
    }
}

