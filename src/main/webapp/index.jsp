<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>NexusShop — Red Edition</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
:root{
    --bg:#fff5f5;
    --primary:#7f1d1d;
    --accent:#ef4444;
    --surface:#ffe4e6;
    --card:#ffffff;
    --muted:#777;
}

body{
    margin:0;
    font-family:Inter;
    background:var(--bg);
}

/* HEADER */
header{
    background:linear-gradient(135deg,#7f1d1d,#b91c1c);
    color:white;
    padding:15px 20px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.brand{
    font-family:Poppins;
    font-size:22px;
    font-weight:700;
}

.search{
    background:white;
    border-radius:50px;
    padding:6px 12px;
}

.search input{
    border:none;
    outline:none;
}

/* HERO */
.hero{
    text-align:center;
    color:white;
    padding:80px 20px;
    background:
    linear-gradient(rgba(127,29,29,0.8),rgba(127,29,29,0.8)),
    url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80') center/cover;
}

.btn{
    padding:10px 20px;
    border:none;
    border-radius:30px;
    cursor:pointer;
    margin:10px;
}

.btn-primary{
    background:linear-gradient(135deg,#ef4444,#991b1b);
    color:white;
}

/* GRID */
.grid{
    display:grid;
    gap:20px;
    padding:40px;
}

.categories{
    grid-template-columns:repeat(auto-fit,minmax(150px,1fr));
}

.products{
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
}

/* CARDS */
.cat-card,.product{
    background:white;
    padding:15px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 10px 20px rgba(0,0,0,0.05);
    transition:.3s;
}

.cat-card:hover,.product:hover{
    transform:translateY(-5px);
    box-shadow:0 15px 30px rgba(239,68,68,0.2);
}

.product img{
    width:100%;
    height:180px;
    object-fit:cover;
    border-radius:10px;
}

/* BUTTON */
.add-btn{
    background:#ef4444;
    color:white;
    border:none;
    padding:8px;
    width:100%;
    border-radius:8px;
    cursor:pointer;
}

/* DEAL */
.deal{
    display:flex;
    gap:20px;
    background:#ffe4e6;
    padding:20px;
    margin:40px;
    border-radius:12px;
}

.deal img{
    width:40%;
    border-radius:12px;
}

/* FOOTER */
footer{
    background:#7f1d1d;
    color:#fecaca;
    text-align:center;
    padding:20px;
}
</style>
</head>

<body>

<header>
<div class="brand">NexusShop</div>
<div class="search">
<input type="text" id="searchInput" placeholder="Search...">
</div>
</header>

<section class="hero">
<h1>Premium Red Collection</h1>
<p>Shop the latest products with style</p>
<button class="btn btn-primary">Shop Now</button>
</section>

<section class="grid categories" id="categories"></section>

<section class="grid products" id="products"></section>

<section class="deal">
<img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80">
<div>
<h2>MacBook Air M2</h2>
<p>Special Deal Price</p>
<h3>$999</h3>
<button class="btn btn-primary">Buy Now</button>
</div>
</section>

<footer>
© 2026 NexusShop
</footer>

<script>
const categories=[
"Phones","Laptops","Clothing","Shoes","Accessories"
];

const products=[
{name:"iPhone 14",price:999,img:"https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb"},
{name:"MacBook Pro",price:1999,img:"https://images.unsplash.com/photo-1593642632823"},
{name:"Sneakers",price:150,img:"https://images.unsplash.com/photo-1542291026"},
{name:"Watch",price:300,img:"https://images.unsplash.com/photo-1523275335684"}
];

const catDiv=document.getElementById("categories");
categories.forEach(c=>{
let el=document.createElement("div");
el.className="cat-card";
el.innerHTML=c;
catDiv.appendChild(el);
});

const prodDiv=document.getElementById("products");
function render(list){
prodDiv.innerHTML="";
list.forEach(p=>{
let el=document.createElement("div");
el.className="product";
el.innerHTML=`
<img src="${p.img}">
<h4>${p.name}</h4>
<p>$${p.price}</p>
<button class="add-btn">Add to Cart</button>
`;
prodDiv.appendChild(el);
});
}

render(products);

document.getElementById("searchInput").addEventListener("input",(e)=>{
let val=e.target.value.toLowerCase();
render(products.filter(p=>p.name.toLowerCase().includes(val)));
});
</script>

</body>
</html>
