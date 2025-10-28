
#include<stdio.h>
#include<stdlib.h>
struct node{
	int data;
	struct node* link;
};
struct node* new_node(int data){
	struct node* node=(struct node*)malloc(sizeof(struct node));
	node->data=data;
	node->link=NULL;
	return node;
}
struct node* no_duplicate(struct node*head){
	struct node* new_head=NULL;
	struct node* new_tail=NULL;
	struct node* current=head;
	while(current!=NULL){
		int count=1;
		while(current->link!=NULL&&current->data==current->link->data){
			count++;
			current=current->link;
		}
		if(count==1){
			struct node*temp=new_node(current->data);
			if(new_head==NULL){
				new_head=temp;
				new_tail=temp;
			}
		}
	}
	return new_head;
}
void print_list(struct node*new_head){
	struct node*current=new_head;
	while(current!=NULL){
		printf("%d",current->data);
		current=current->link;
	}
	
}
int main(){
	struct node*h1=new_node(1);
	struct node*h2=new_node(2);
	struct node*h3=new_node(3);
	struct node*h4=new_node(3);
	struct node*h5=new_node(4);
	struct node*h6=new_node(5);
	struct node*h7=new_node(5);
	h1->link=h2;
	h2->link=h3;
	h3->link=h4;
	h4->link=h5;
	h5->link=h6;
	h6->link=h7;
	h7->link=NULL;
	print_list(h1);
	struct node*aa =no_duplicate(h1);
	print_list(aa);
}