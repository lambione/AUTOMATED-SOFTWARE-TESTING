#include "BinaryTree.h"
#include <iostream>
#include <functional>
#include <algorithm>

// ADDITION
bool testcase0() {
    BinaryTree tree;

    // Adding sorted numbers, does the else part
    for (int i=0; i<5; i++) {
        tree.add(i);
    }

    // This does the firts if part, adding a smaller element than what is already in the tree
    tree.add(20);
    tree.add(15);

    return true;
}

// REMOVAL + some addition
bool testcase1() {
    BinaryTree tree;

    // Diagonal of two numbers right
    for (int i=0; i<3; i++) {
        tree.add(i);
    }

    // creates a split on rhs plus another split on rhs bothhav etwo nodes
    int numbers[5] = {20,15,70,35};
    for (auto num: numbers) {
        tree.add(num);
    }

    // Removal of 20 covers right subtree != nullptr and smallest replacement
    for (auto num:numbers) {
        tree.remove(num);
    }

    // removed remainin diagonal of 0 1 2 ,
    // First remove 1, then 2, then root
    bool removal = tree.remove(1);
    // bool removal1 = tree.remove(2);
    bool removal2 = tree.remove(0); // root

    return removal && removal2;

}

// Last else in remove and parent removal
bool testcase2() {
    // Balanced tree of height 3
    BinaryTree tree;
    int numbers[8] = {40,30,50,20,35,45,60};
    for (auto num: numbers) {
        tree.add(num);
    }
    // Should be false
    bool removal = tree.remove(80);
    // Should be true
    bool removal1 = tree.remove(30);

    return !removal && removal1;
}

// remove_largest by : create the left half of a diamond as a tree
bool testcase3() {
    BinaryTree tree;
    int numbers[6] = {15,14,8,9,10,11};
    for (auto x: numbers) {
        tree.add(x);
    }
    bool removal =tree.remove(14);
    return removal == true;
}




// TODO add test cases to achieve 100% line coverage in BinaryTree.cpp
std::function<bool()> tests[] = {
        testcase0,
        testcase1,
        testcase2,
        testcase3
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

