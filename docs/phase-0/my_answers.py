# Task 1: return only the even numbers of a list
def evens(numbers):
    result = []

    for num in numbers:
        if num % 2 == 0:
            result.append(num)

    return result


print(evens([1, 2, 3, 4, 5, 6]))
print(evens([10, 15, 20]))

#Task 2: With pandas, load the `diagnostic.orders` table into a DataFrame (reuse your `check_connection.py` engine) and count the orders per status.
#Did not finish

# Task 3: In your own words: what is the difference between a list and a dictionary, and when would you use each?
#I would use a list for a collection of items and a dictionary for structured data where each value has a specific key.

#- Which tasks felt easy, which felt impossible, and which did you solve by guessing? A: SQL was pretty easy at the beggining and then the second from last needed to search, but the last one i wasn't able without AI assisting; Pandas' question i didn't
#- Rate yourself 1-5 on: SQL joins(3), SQL aggregation(3), SQL window functions(1), Python basics(3), pandas(1), Git(3).
