# account_creation.sh
# This program gathers input from the user in order
# to create a user account for them and add them to
# designated groups.
# 9/15/25
# By Heidi Blank

echo "Creating an Account"
echo

# Gathering user input
echo -n "Enter First and Last Name: "
read name

first_name="${name%% *}"
last_name="${name##* }"

echo
echo -n "Enter Role (User, AV Tech, Admin): "
read role

echo
echo -n "Name: $first_name "
echo "$last_name"
echo
echo "Role: $role"
echo
echo -n "Are the name and role correct? (yes/no): "
read user_confirm

# Confirming user information
# Re-executes file if there is an issue
while [[ $user_confirm == "no" ]]; do
    echo
    echo "Please try again."
    echo

    # Gathering user input
    echo -n "Enter First and Last Name: "
    read name

    first_name="${name%% *}"
    last_name="${name##* }"

    echo
    echo -n "Enter Role (User, AV Tech, Admin): "
    read role

    echo
    echo -n "Name: $first_name "
    echo "$last_name"
    echo
    echo "Role: $role"
    echo
    echo -n "Are the name and role correct? (yes/no): "
    read user_confirm
done


# Adds usernames and adds to groups if applicable
sudo useradd "$first_name-$last_name"
if [[ $role == "AV Tech" ]]; then
    sudo usermod -aG video "$first_name-$last_name"
    sudo usermod -aG audio "$first_name-$last_name"
fi

    if [[ $role == "Admin" ]]; then
    sudo usermod -aG root "$first_name-$last_name"
fi



# Displays information
echo
echo "Account Information:"
groups "$first_name-$last_name"
echo
echo "Account has been successfully created."
