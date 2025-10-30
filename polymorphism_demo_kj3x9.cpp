#include <iostream>
#include <string>

// Base class
class Animal {
protected:
    std::string name;
    int age;

public:
    // Constructor
    Animal(const std::string& animalName, int animalAge) : name(animalName), age(animalAge) {
        std::cout << "Animal constructor called for " << name << std::endl;
    }

    // Virtual destructor
    virtual ~Animal() {
        std::cout << "Animal destructor called for " << name << std::endl;
    }

    // Virtual function
    virtual void makeSound() const {
        std::cout << name << " makes a sound." << std::endl;
    }

    // Regular function
    void displayInfo() const {
        std::cout << "Name: " << name << ", Age: " << age << std::endl;
    }
};

// Derived class
class Dog : public Animal {
private:
    std::string breed;

public:
    // Constructor
    Dog(const std::string& dogName, int dogAge, const std::string& dogBreed) 
        : Animal(dogName, dogAge), breed(dogBreed) {
        std::cout << "Dog constructor called for " << name << std::endl;
    }

    // Destructor
    ~Dog() {
        std::cout << "Dog destructor called for " << name << std::endl;
    }

    // Override the virtual function
    void makeSound() const override {
        std::cout << name << " barks: Woof! Woof!" << std::endl;
    }

    // Additional function specific to Dog
    void fetch() const {
        std::cout << name << " is fetching the ball." << std::endl;
    }

    // Override displayInfo to include breed
    void displayInfo() const {
        Animal::displayInfo();
        std::cout << "Breed: " << breed << std::endl;
    }
};

int main() {
    std::cout << "Creating an Animal object:" << std::endl;
    Animal animal("Generic Animal", 5);
    animal.makeSound();
    animal.displayInfo();

    std::cout << "\nCreating a Dog object:" << std::endl;
    Dog dog("Buddy", 3, "Golden Retriever");
    dog.makeSound();  // Calls overridden function
    dog.displayInfo(); // Calls Dog's version of displayInfo
    dog.fetch();       // Calls Dog-specific function

    std::cout << "\nDemonstrating polymorphism:" << std::endl;
    Animal* animalPtr = &dog;  // Base class pointer to derived class object
    animalPtr->makeSound();    // Calls Dog's version due to virtual function

    return 0;
}