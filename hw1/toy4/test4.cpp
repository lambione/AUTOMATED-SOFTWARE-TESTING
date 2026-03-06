#include "prime.h"
#include <iostream>
#include <functional>

// n equals 2 -> TRUE
// n1 equals 3 -> TRUE

// FALSE FROM HERE 
// n2 less than 1, modulo 2 and 3 
// n3 less than 1, only modulo 2
// n4 less than 1, only modulo 3
// n5 only modulo 2, 3
// n6 only modulo 2
// n7 only modulo 3
// n8 less equals 1 only

// FOR LOOP
// n9 first or condition 25 % 5 = 0
// n10 second condition 49 % 7 = 0
// n11 both conditions are false just for a single iteration
// n12 both conditions are true 35 % 5,7 = 0 
// n13 directly to the last return



bool test_prime(const std::vector<int>& values) {
    std::vector<bool> answers;

    for (auto x : values) {
        bool res = is_prime(x);
        answers.push_back(res);
    }

    int true_counter = 0;
    int false_counter = 0;
    for (auto a : answers){
        if (a == true) {
            true_counter += 1;
        } else {
            false_counter += 1;
        }
    }
    
    return (true_counter == 4) && (false_counter == (answers.size() - 4));
}

std::vector<int> values = {2,3,-6,-4,-9,6,4,9,1,25,49,29,(7*5),23};

// TODO add test cases to achieve 100% branch coverage (taken at least once) in prime.cpp
std::function<bool()> tests[] = {
        [] () { return test_prime(values); }
};

int main() {
    unsigned ran = 0, passed = 0;
    for (auto test : tests) {
        ran++;
        passed += test();
    }
    std::cout << "Passed " << passed << "/" << ran << " test cases!" << std::endl;
    return 0;
}

