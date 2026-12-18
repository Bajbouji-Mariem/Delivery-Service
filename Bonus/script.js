const table= document.getElementById("deliveryRows");
const form = document.getElementById("deliveryForm");
const totalCount = document.getElementById("totalCount");
const pendingCount = document.getElementById("pendingCount");
const deliveredCount = document.getElementById("deliveredCount");
const selectCouriers= document.getElementById("courier");
const reference= document.getElementById("reference");
const amount = document.getElementById("amount");
const referenceError = document.getElementById("referenceError");
const amountError = document.getElementById("amountError");
const message=document.getElementById("messageValidation");
const count = document.getElementById("listCounter");
let deliveries = await fetchDeliveries();
let couriers = await fetchCouriers();
count.textContent= `${deliveries.length} livrations`
//  afficher les donnes dans la table
function remplirTable()
{
    table.innerHTML =""
    deliveries.forEach(delivery => {
    table.innerHTML += `
        <tr>
            <td>${delivery.order_reference}</td>
            <td>${delivery.description}</td>
            <td>${delivery.amount}</td>
            <td>${delivery.status}</td>
            <td>${delivery.delivery_date}</td>
            <td>${delivery.name.toUpperCase()}</td>
        </tr>
    `;
});
}

remplirTable()
statistique();

form.addEventListener("submit",async(e)=>{
    e.preventDefault();
    await ajouter();
    deliveries=await fetchDeliveries();
    remplirTable()
    statistique();
    count.textContent= `${deliveries.length} livrations`
})




function statistique()
{

    totalCount.textContent=deliveries.length;
    pendingCount.textContent=deliveries.filter(delivery=>delivery.status==='pending').length;
    deliveredCount.textContent=deliveries.filter(delivery=>delivery.status==='delivered').length;
   
    selectCouriers.replaceChildren();
    let option = document.createElement("option");
    option.value="";
    option.textContent="Sélectionner un livreur";
    selectCouriers.append(option);
    couriers.forEach(c=>{
    let option = document.createElement("option");
    option.value=c.id_courier;
    option.textContent=c.name;
    selectCouriers.append(option);
    })
}

function ajouter()
{
  let formdata = new FormData(form);
  let delivery={
      courier_id      :formdata.get("courier_id"),
      order_reference :formdata.get("order_reference"),
      description     :formdata.get("description"),
      amount          :formdata.get("amount"),
      status          :formdata.get("status"),  
      delivery_date   :formdata.get("delivery_date")
  }
        // order_reference : unique
        let existe = deliveries.some(
        d => d.order_reference == delivery.order_reference
        );
        let regexReference = /^\d+$/;
        if (existe) {
            referenceError.textContent = "Cette référence existe déjà !";
            referenceError.classList.remove("hidden");
            referenceError.style.color = "red";
            reference.style.border = "2px solid red";

            return false;
        }
        
        // order_reference : chiffres uniquement
       
        else if (!regexReference.test(delivery.order_reference)) {
            referenceError.textContent ="La référence doit contenir uniquement des chiffres !";
            referenceError.classList.remove("hidden");
            referenceError.style.color = "red";
            reference.style.border = "2px solid red";
            return false;
        }
        else
        {
            referenceError.textContent ="";
            referenceError.classList.add("hidden");
            referenceError.style.color = "";
            reference.style.border = "";
        }

        if (Number(delivery.amount) <= 0) {
            amountError.textContent ="Le montant doit être un nombre positif !";
            amountError.classList.remove("hidden");
            amountError.style.color = "red";
            amount.style.border = "2px solid red";
            return false;
        }
        else
        {
            amountError.textContent ="";
            amountError.classList.add("hidden");
            amountError.style.color = "";
            amount.style.border = "";
        }
        fetch("../backend/insert.php", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify(delivery)
      });

       message.textContent="livration bien Ajjoutee";
       message.style.color="green";
       form.reset();
   

}
async function fetchDeliveries() {
     try{

        let response = await fetch('../backend/get.php?table=deliveries');
        if(!response.ok) throw new Error("Error :",response.status);
        let data = await response.json();

        return  data;


     }
     catch(error){
              console.log(error.message)
     }


}
async function fetchCouriers() {
     try{

        let response = await fetch('../backend/get.php?table=couriers');
        if(!response.ok) throw new Error("Error :",response.status);
        let data = await response.json();

        return  data;


     }
     catch(error){
              console.log(error.message)
     }


}


