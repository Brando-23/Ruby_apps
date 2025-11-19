document.addEventListener("DOMContentLoaded",()=>{
    const form=document.getElementById("postform");
    if(form){
        form.addEventListener("ajax:send",()=>{
            document.getElementById("loader").style.display="block";
        })
    }
})