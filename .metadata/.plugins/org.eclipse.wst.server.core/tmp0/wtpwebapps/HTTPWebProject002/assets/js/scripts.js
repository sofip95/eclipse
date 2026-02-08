function delete_confirm(event) {
   if(confirm("¡ADVERTENCIA!.")) {
       return true;
    } else {
        event.preventDefault();
    }
}

alert('loaded');