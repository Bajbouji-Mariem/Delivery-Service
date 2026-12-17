let table= document.getElementById("deliveryRows");
 async function fetchData() {
     try{

        let response = await fetch('../backend/get.php');
        if(!response.ok) throw new Error("Error :",response.status);
        let data = await response.json();

        return  data;


     }
     catch(error){
              console.log(error.message)
     }


}


let deliveries = await fetchData();
  table.innerHTML =""
deliveries.forEach(delivery => {
    table.innerHTML += `
        <tr>
            <td>${delivery.order_reference}</td>
            <td>${delivery.amount}</td>
            <td>${delivery.status}</td>
            <td>${delivery.delivery_date}</td>
        </tr>
    `;
});

let totalCount = document.getElementById("totalCount");
let pendingCount = document.getElementById("pendingCount");
let deliveredCount = document.getElementById("deliveredCount");
totalCount.textContent=deliveries.length;
pendingCount.textContent=deliveries.filter(delivery=>delivery.status==='pending').length;
deliveredCount.textContent=deliveries.filter(delivery=>delivery.status==='delivered').length;