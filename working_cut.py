"""Stock preparation. Each of the guide bolts has one under-head cut and no drilling."""
import csv
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.units import mm
from reportlab.lib.pagesizes import A4,landscape
from presentation.scripts.lib.assembly_book_sheets import sheet_header


def publish(folder,d,**kwargs):
    output=folder/"assembly"
    if "cut" not in d["operations"]:
        return None
    spec=d["cut_stock"]
    part=d["guide_recipe"]["hardware"][spec["source"]]
    count=part[2]
    length=d[spec["length_field"]]
    if count!=spec["quantity"] or not 0<length<spec["stock_length_mm"]:
        raise ValueError("Compare cut dimensions and guide bolt count with the BOM")
    row=dict(spec,finished_mm=length,stock=part[0])
    with (output/"cut_list.csv").open("w",newline="",encoding="utf8") as f:
        writer=csv.DictWriter(f,fieldnames=row,lineterminator="\n")
        writer.writeheader()
        writer.writerow(row)
    page=Canvas(str(output/"cut_sheet.pdf"),pagesize=landscape(A4),invariant=1)
    data=dict(configuration_title=d["guide_recipe"]["description"],cut=row,style=dict(page_mm=[297,210],margin_mm=6,border_width_pt=3,component_border_width_pt=1.1))
    draw(page,data,"cut_sheet")
    page.showPage()
    page.save()
    start=22
    end=start+length
    (output/"guide.svg").write_text(f"""<svg xmlns="http://www.w3.org/2000/svg" width="140mm" height="60mm" viewBox="0 0 140 60">
<title>G1. Side marking reference at 1:1, dimensions in mm</title>
<g id="outline" fill="none" stroke="black" stroke-width=".18">
<path d="M18 15 H22 V25 H18 Z M22 17 H{start+row['stock_length_mm']} v6 H22 Z"/></g>
<g id="cut" stroke="#00848A" stroke-width=".2"><path d="M{end} 11 V29"/></g>
<g id="annotations" font-family="sans-serif" font-size="3.6">
<text x="17" y="7">G1   /   {count} off   /   {part[0]}   /   underside datum</text>
<path d="M22 32 H{end} M22 29 V35 M{end} 29 V35" stroke="black" stroke-width=".18"/>
<text x="25" y="39">Keep {length} mm under head. Deburr cut end.</text>
<path d="M22 48 h50 m-50 -2 v4 m50 -4 v4" stroke="black" stroke-width=".2"/>
<text x="22" y="56">Check bar   50 mm   /   No drilling</text></g></svg>""",encoding="utf8")
    return row


def draw(pdf,data,kind):
    row=data["cut"]
    length=row["finished_mm"]
    stock=row["stock_length_mm"]
    qty=row["quantity"]
    title="Cut list" if kind=="cut_list" else "Cut sheet"
    sheet_header(pdf,data,title)
    def label(x,y,text,size=11,bold=False):
        pdf.setFont("Helvetica-Bold" if bold else "Helvetica",size)
        pdf.drawString(x*mm,(210-y)*mm,text)
    def line(x,y,u,v):
        pdf.line(x*mm,(210-y)*mm,u*mm,(210-v)*mm)
    label(16,40,f"G1    /    Smooth guide bolts    /    {qty} required",18,True)
    if kind=="cut_list":
        for x,header,text in [(16,"ID","G1"),(38,"Qty",str(qty)),(65,"Stock",row["stock"]),(144,"Material",row["material"]),(190,"Shank","6 mm"),(225,"Finished",f"{length} mm each")]:
            label(x,60,header,12,True)
            label(x,74,text,12)
        line(16,65,277,65)
        line(16,82,277,82)
        label(16,101,"Before cutting",16,True)
        label(16,115,f"Choose partially threaded bolts with at least {length} mm of smooth shank below each head.")
        label(16,128,"Mark from the underside of each hex head. Leave the head intact. Exclude the head from both lengths.")
        label(16,141,row["allowance"]+" Keep the smooth section and discard the threaded end.")
        label(16,154,row["operation"]+" "+row["drilling"])
        label(16,167,"Test both guides in the fixed base before seating the heads in the sliding jaw in step 3.")
        label(16,188,"The parts inventory counts the original bolts. G1 identifies those same two bolts after cutting.",10)
        return
    label(16,52,f"{row['stock']}   /   {row['material']}   /   side view at 2:1 on A4   /   all dimensions in mm")
    start=44
    end=start+2*length
    last=start+2*stock
    pdf.rect((start-8)*mm,110*mm,8*mm,20*mm)
    pdf.rect(start*mm,114*mm,2*stock*mm,12*mm)
    pdf.setLineWidth(.7)
    for i in range(end+4,last,4):line(i-4,96,i,84)
    pdf.setLineWidth(1.4)
    line(end,70,end,106)
    label(start-16,76,"Keep head",10)
    label(start+20,76,"Keep smooth shank",11,True)
    label(end+4,76,"Cut here",11,True)
    label(end+6,104,"Waste",10)
    label(last+3,91,"Ø6",11)
    for y,right,caption in [(116,end,f"{length} mm finished"),(134,last,f"{stock} mm stock")]:
        line(start,y,right,y)
        for u in (start,right):line(u,y-3,u,y+3)
        label((start+right)/2-17,y-3,caption,12,True)
    label(16,154,"Datum    /    underside of the bolt head. Saw on the waste side of the mark.")
    label(16,166,"Deburr both cut ends. Check the smooth lengths match before assembly. No drilling.")
    line(16,187,66,187)
    for u in (16,66):line(u,185,u,189)
    label(70,188,"50 mm page check at actual print size",10)

