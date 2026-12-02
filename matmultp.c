#include <stdio.h>

//function to get input for rows and columns as positive int
int getInteger(const char *prompt){
    int value;

    do{
        printf("%s", prompt);
        scanf("%d", &value);
        if (value < 1) printf("The number must be at least 1. \n");
        printf("\n");

    }while (value < 1);

    return value;
}

//function to input the numbers into the matrix
void inputNumbers(int rows, int columns, int matrix[rows][columns]){    
    //loop through number of rows and columns (for loop)
    for (int i=0; i<rows; i++){
        for (int s=0; s<columns; s++){
            //input values at matrix[row][col]
            printf("Enter a value for [%d][%d]: ", i,s);
            scanf("%d", &matrix[i][s]);
        }
    }
} 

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
}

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
}

int main(void){

    //ASK USER FOR INPUT
    int rows1, columns1;
    int rows2, columns2;
    //boolean
    int x = 0;

    //while x is false
    while(x != 1){
        //how many rows and columns for matrix 1
        rows1 = getInteger("Enter the number of rows for the first matrix: ");
        columns1 = getInteger("Enter the number of columns for the first matrix: ");

        //how many rows and columns for matrix 2
        rows2 = getInteger("Enter the number of rows for the second matrix: ");
        columns2 = getInteger("Enter the number of columns for the second matrix: ");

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
}

