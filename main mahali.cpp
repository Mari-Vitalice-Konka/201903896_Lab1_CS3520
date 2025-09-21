#include <iostream>
using namespace std;

int main() {
	int cattle;
	cout<<"Enter the number of cattle you have: "<<endl;
	cin>>cattle;
	
	if (cattle < 10){
		cout<<"Not wnough for lobola!"<<endl;
	}else if (cattle >=10 && cattle< 35){
		cout<<"Small herd"<<endl;
	}else{
		cout<<"Wealthy cattle owner!!"<<endl;
	}
	return 0;
}
