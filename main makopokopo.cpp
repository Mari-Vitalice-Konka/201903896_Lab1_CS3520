#include <iostream>
using namespace std;

int main() {
	int litres,containers,remainder;
	cout<<"Enter a quantity of makopokopo: "<<endl;
	cin>>litres;
	
	containers= litres / 20;//number of makopokopo
	remainder = litres % 20;//number of litres that remain
	
	cout<<"That makes "<<containers<<" makopokopo, having "<<remainder<<" litres remaining"<<endl;
	
	
	return 0;
}
