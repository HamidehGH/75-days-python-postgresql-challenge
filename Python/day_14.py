# Demonstrate strict error handling: Write a division function utilizing try, except, else, and finally blocks.

def divide(a, b):
    try:
        result = a / b
    except ZeroDivisionError:
        print("Cannot divide by zero!")
    except TypeError:
        print("Must be numbers!")
    else:
        print(f"Success: {result}")
    finally:
        print("Execution completed.")

divide(3, 'n')