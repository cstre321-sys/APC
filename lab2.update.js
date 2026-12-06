// APC 410
// Lab 2
// Cassie Stremkowski


//Important note: Since update command is deprecated in the new version of MongoDB database, 
//please use updateMany command instead of update command whenever you need to use update command

//Step 1: Decrease the third date score of the restaurant "Wendy'S" by 1.
//Write your command(s) to finish step 1 after this line

db.restaurants.updateOne(
{ _id: ObjectId("6ada597c5f0c2263fc7313ad") },
	{ $inc: { "grades.2.score": -1 } }
	);
	
	

var q1 = db.restaurants.find()
//Result:
print('')
print('Collection restaurants after step 1:')
while(q1.hasNext()){
	printjson(q1.next());
}


//Step 2: Delete the "coord" field from the "address" field of the restaurant "Morris Park Bake Shop".
//Write your command(s) to finish step 2 after this line

db.restaurants.updateOne(
{_id: ObjectId("6ada597c5f0c2263fc7313ac") },
	{ $unset: {"address.coord" : ""}});

var q2 = db.restaurants.find()
//Result:
print('')
print('Collection restaurants after step 2:')
while(q2.hasNext()){
	printjson(q2.next());
}


//Step 3: Insert the following review into the "reviews" array of the restaurant(s) whose borough is "Brooklyn"
/*
{
  "name": "Weimin He",
  "date": "January 3, 2019",
  "rating": 5,
  "comments": "This restaurant is terrific"
}
*/
//Write your command(s) to finish step 3 after this line

db.restaurants.updateMany(
{borough: "Brooklyn"},
	{$push: 
		{reviews: {
			"name": "Weimin He",
  "date": "January 3, 2019",
  "rating": 5,
	"comments": "This restaurant is terrific"}}});
	

var q3 = db.restaurants.find()
//Result:
print('')
print('Collection restaurants after step 3:')
while(q3.hasNext()){
	printjson(q3.next());
} 


//Step 4: Insert the following two reviews into the "reviews" array of the restaurant(s) whose cuisine is "Irish"
// if the "reviews" array does not exist, create the array and insert the data.
/*
{
  "name": "Weimin He",
  "date": "January 3, 2019",
  "rating": 3,
  "comments": "This restaurant is not good"
}

{
  "name": "Robert Dollinger",
  "date": "January 3, 2019",
  "rating": 5,
  "comments": "This restaurant is my favorite"
}
*/
//Write your command(s) to finish step 4 after this line

db.restaurants.updateMany(
{cuisine: "Irish"},
	{$push: 
		{reviews: {
			  "name": "Weimin He",
  "date": "January 3, 2019",
  "rating": 3,
  "comments": "This restaurant is not good",

  "name": "Robert Dollinger",
  "date": "January 3, 2019",
  "rating": 5,
  "comments": "This restaurant is my favorite"
			}}});


var q4 = db.restaurants.find()
//Result:
print('')
print('Collection restaurants after step 4:')
while(q4.hasNext()){
	printjson(q4.next());
} 


//Step 5: Insert the following review into the "reviews" array of the restaurant(s) whose cuisine is "Irish"
// if the "reviews" array does not exist, create the array and insert the data.
// Only include the first two elements in the "reviews" array
/*
{
  "name": "John Smith",
  "date": "September 15, 2022",
  "rating": 5,
  "comments": "This restaurant is very good"
}
*/
//Write your command(s) to finish step 5 after this line

db.restaurants.updateMany(
{cuisine: "Irish"},
	{$push:
		{reviews:
			{$each:
				[{"name": "John Smith",
  "date": "September 15, 2022",
  "rating": 5,
				"comments": "This restaurant is very good"}],
				$slice: 2
	}}});		
	

var q5 = db.restaurants.find()
//Result:
print('')
print('Collection restaurants after step 5:')
while(q5.hasNext()){
	printjson(q5.next());
} 


//Step 6: Delete the first grade of the restaurant "Morris Park Bake Shop".
//Write your command(s) to finish step 6 after this line

db.restaurants.updateOne(
{_id: ObjectId("6ada597c5f0c2263fc7313ac") },
	{$pop : {grade : -1}});

var q6 = db.restaurants.find()
//Result:
print('')
print('Collection restaurants after step 6:')
while(q6.hasNext()){
	printjson(q6.next());
}

