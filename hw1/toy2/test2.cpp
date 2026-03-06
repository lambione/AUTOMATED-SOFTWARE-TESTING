#include "LinkedList.h"
#include <iostream>
#include <functional>
#include <stdexcept>

// push front an elem in three situations
bool testcase1(){
    LinkedList list;
    for(int i = 0; i< 5; i++) {
        list.push_front(i);
    }

    return list.size() == 5;
}

// push back in three situations
// erase an element inside the list as head, tail and in between
bool testcase2() {
    LinkedList list;
    for (int i = 0; i<5;i++){
        list.push_back(i);
    }

    for (int i = 4; i> -1; i--){
        list.erase(i);
    }

    return list.size() == 0;
}

// Erase an element in between two elements
bool testcase3() {
    LinkedList list;
    for (int i = 0; i<5;i++){
        list.push_back(i);
    }

    list.erase(2);

    return list.size() == 4;
}

// erase an element in the first half and one in the second half
bool testcase4() {
    LinkedList list;
    for (int i = 0; i<15;i++){
        list.push_back(i);
    }

    list.erase(3);
    list.erase(12);

    return list.size() == 13;
}


// Erase a non existing index
bool testcase5() {
    LinkedList list;
    bool erasing = list.erase(2);

    return erasing == false;
}

// Accessing list elements
bool testcase6() {
    LinkedList list;
    list.push_back(3);
    list.push_back(4);

    int op =  list[0];
    return op == 3;
}

// Throwing list elemens NOT EXISTING
bool testcase7() {
    LinkedList list;

    try{
        int x = list[0];
    } catch (std::out_of_range &e){
        return true;
    }

    return false;

}



// TODO add test cases to achieve 100% line coverage in LinkedList.cpp
std::function<bool()> tests[] = {
        testcase1,
        testcase2,
        testcase3,
        testcase4,
        testcase5,
        testcase6,
        testcase7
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

