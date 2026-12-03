#include <stdio.h>
#include <ctype.h>
#include <stdlib.h>
#include <string.h>
#include <stdbool.h>

#define BUFFER_SIZE 100

//all the functions
bool parseInt(char *string, int *integer);

int getInt(void);

void inputNumbers(int rows, int columns, int matrix[rows][columns]);

void printMatrix(int rows, int columns, int matrix[rows][columns]);

void multiplyMatrices(int r1, int r2, int c1, int c2,
    int m1[r1][c1], int m2[r2][c2], int m3[r1][c2]);


//main
int main(void){

    //ASK USER FOR INPUT
    int rows1, columns1;
    int rows2, columns2;
    //booleans
    int x = 0;

    //while x is false
    while(x != 1){
        //how many rows and columns for matrix 1
        printf("Enter the number of rows for the first matrix: ");
        rows1 = getInt();
        if (rows1 < 1) printf("Must be a positive integer.\n");
        rows1 = getInt();
        printf("Enter the number of columns for the first matrix: ");
        columns1 = getInt();
        if (columns1 < 1) printf("Must be a positive integer.\n");
        columns1 = getInt();


        //how many rows and columns for matrix 2
        printf("Enter the number of rows for the second matrix: ");
        rows2 = getInt();
        if (rows2 < 1) printf("Must be a positive integer.\n");
        rows2 = getInt();
        printf("Enter the number of columns for the second matrix: ");
        columns2 = getInt();
        if (columns2 < 1) printf("Must be a positive integer.\n");
        columns2 = getInt();

        //check if matrices can be multiplied
        if (columns1 != rows2) {
            //if not ask again
            printf ("These two matrices cannot be multiplied, pick again. \n\n");
        }
        else x = 1;
    }

    //declare matrix1 and matrix2
    int matrix1 [rows1][columns1];
    int matrix2 [rows2][columns2];

    //ask user for values in matrix 1
    inputNumbers(rows1, columns1, matrix1);
    //print matrix 1
    printf("Matrix1: \n");
    printMatrix(rows1, columns1, matrix1);
    printf("\n");

    //ask user for values in matrix 2
    inputNumbers(rows2, columns2, matrix2);
    //print matrix 2
    printf("Matrix2: \n");
    printMatrix(rows2, columns2, matrix2);
    printf("\n");

    //declare matrix 3 (result), with m3[m1.rows][m2.columns]
    int matrix3 [rows1][columns2];
    
    //CALCULATION
    //multuply twomatrices
    multiplyMatrices(rows1, rows2, columns1, columns2, matrix1, matrix2, matrix3);

    //print matrix 3
    printf("Result: \n");
    printMatrix(rows1, columns2, matrix3);
    

    return 0;
}//main end




//function to convert the input into a int, without letting other types be a part of the input
bool parseInt(char *string, int *integer){
    //loop through the string checking if the current char is a whitespace
    int i = 0;
    while(isspace(string[i])) i++;

    //check if there is no characters left in the string
    int length = strlen(string);
    if (length == i) return false;

    //declare a buffer that is going to hold characters and a var to keep track inside
    char integerBuffer[BUFFER_SIZE];
    int intChars = 0;

    //check if the user inputed a negative int
    if (string[i] == '-') {
        integerBuffer[intChars] = '-';
        intChars++;
        i++;

        //if there is a - after digit its illigal
        if (!isdigit(string[i])) return false;
    }

    //loop through the string until the end or until the whitspace
    while (length > i && !isspace(string[i])){
        //if the character is not a digit return false
        if (!isdigit(string[i])) return false;

        //add the nuber to the integerBuffer
        integerBuffer[intChars] = string[i];

        intChars++;
        i++;
    }

    //add a null pointer
    integerBuffer[intChars] = '\0';

    //go through the trailing whitespaces and check if the string is done
    while(isspace(string[i])) i++;
    if (string[i] != '\0') return false;

    //convert the string into an integer
    *integer = atoi(integerBuffer);

    return true;

}//parse_Int end




//function to get the user input
int getInt(void){
    int integerValue;
    bool parsedCorrect = true;

    do{
        //store the user input into a char buffer
        char characterBuffer[BUFFER_SIZE];

        //get the input from terminal, store the characters into buffer of BUFFER_SIZE
        fgets(characterBuffer, BUFFER_SIZE, stdin);

        //check if the string was sucessfuly parsed to int
        parsedCorrect = parseInt(characterBuffer, &integerValue);

        //if it wasnt parsed correct ask the user for an integer
        if (!parsedCorrect) printf("Must be a positive integer.\n");
    } while(!parsedCorrect);

    return integerValue;
}




//function to input the numbers into the matrix
void inputNumbers(int rows, int columns, int matrix[rows][columns]){    
    //loop through number of rows and columns (for loop)
    for (int i=0; i<rows; i++){
        for (int s=0; s<columns; s++){
            //input values at matrix[row][col]
            printf("Enter a value for [%d][%d]: ", i,s);
            matrix[i][s] = getInt();
        }
    }
}// inputNumbers end




//function to print the matrix
void printMatrix(int rows, int columns, int matrix[rows][columns]){  
    //loop through number of rows and columns
    for (int i=0; i<rows; i++){
        for (int s=0; s<columns; s++){
            if (s == 0) printf("|  ");
            printf("%d ", matrix[i][s]);
            if (s == columns - 1) printf(" |");
        }
        printf("\n");
    }
}//printMatrix end





//function to multiply two matrices
void multiplyMatrices(int r1, int r2, int c1, int c2,
    int m1[r1][c1], int m2[r2][c2], int m3[r1][c2]){
        //for (less then matrix3.rows)
        for (int i=0; i<r1; i++){
            //for (less then matrix3.columns)
            for (int k=0; k<c2; k++){
                //initialize sum variable
                int sum = 0;
                //for(less then matrix1.columns)
                for (int j=0; j<c1; j++){
                    //calculate the spot at m3
                    sum = sum + m1[i][j] * m2[j][k];
                }
                //m3 at that spot = sum
                m3[i][k] = sum;
            }
        }
}//multiplyMatrices end

