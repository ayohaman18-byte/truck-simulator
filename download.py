import urllib.request
import os

urls = [
    # (name, html_url, png_url)
    (
        "map_corridors",
        "https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ7Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpaCiVodG1sXzAwMDY1NzFiZWY5NmQyZTgwNDRmN2ZiYTAzMzA3Y2EzEgsSBxDelYfZ-xoYAZIBIwoKcHJvamVjdF9pZBIVQhMyOTkxOTk5NjI0NDM2MDE0ODk2&filename=&opi=89354086",
        "https://lh3.googleusercontent.com/aida/AP1WRLs_GBcdMK0QY0Xa3UTth6bjFi-7kO1YPRwJMh_L48AZqSfUmtxe8GMgJ_7Ogz1dqWBUiZV2N6DN6TcCptEd0zJK-ItloAqK2HHwsn6nrsxOxbM6nCas2k8WuA_1xFM1cBc_2p5syR8jnIPcxgqYZ_BcBWWnd7G01cnOy5NFYJ-ERDtsElczQ7GRWA1430ahlElOog7dweRMmvT8DFHZIuvy4CIZlbOOJaplo0aCWvmJz2lcBFYHE4WXjA"
    ),
    (
        "executive_summary",
        "https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ7Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpaCiVodG1sXzAwMDY1NzFiZWZhM2UxYzAwOTY4OGNkYTg0MTA3M2I0EgsSBxDelYfZ-xoYAZIBIwoKcHJvamVjdF9pZBIVQhMyOTkxOTk5NjI0NDM2MDE0ODk2&filename=&opi=89354086",
        "https://lh3.googleusercontent.com/aida/AP1WRLsR9yqmdriJSxBexVzGjx8sSrJ_nfg-cYTO2aUactaJx2Rg_Sq6wWXTXNA7kDSx9eJsbij-nqM5dC7_h9jFwSIvlqHcqGLchHfYeTsawUAOXRNp8TGe3cbCvB5cOq6LJa9JVs-rZ5QdXEwilUSZpfeQEQvuwM3eDk5G43_GHpq_38Qtuz6TPApj-H2sOCBfLXRkgfUpE1fVRh332SQBnVuKscS5_VKjYMy_vsSheBAT67Q8-dzyL_WTg7w"
    ),
    (
        "vehicle_systems",
        "https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ7Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpaCiVodG1sXzAwMDY1NzFiZWZiMmIzNmIwNDRmN2ZiYTAzMzA3Y2EzEgsSBxDelYfZ-xoYAZIBIwoKcHJvamVjdF9pZBIVQhMyOTkxOTk5NjI0NDM2MDE0ODk2&filename=&opi=89354086",
        "https://lh3.googleusercontent.com/aida/AP1WRLtt3cXkIoHJfUvWuATtKxidAdfI9fT9PaNpusUx0Wn4SDecqC6zsRtX8aqzxWyO9jsJfgYM55aY8S5sIsk6NBXjbsXuRK1V5moyu2QdnsSaKwcjCh0FKVEApPtX6T-v3bl_GIy7APkf5LEtjPmqWmf-2Zj_LHKk0Vf741mrOWZkkLasPah9bl5urgalBEg8ihN6X-_m5YubkYmNTJmMbLPtes-p4Jhdh49ZJAY-Cf-3vxWz5XsVxV8VU_8"
    ),
    (
        "economy_monetization",
        "https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ7Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpaCiVodG1sXzAwMDY1NzFiZWY2MzRkMTUwOTY4OGNkYTg0MTA3M2I0EgsSBxDelYfZ-xoYAZIBIwoKcHJvamVjdF9pZBIVQhMyOTkxOTk5NjI0NDM2MDE0ODk2&filename=&opi=89354086",
        "https://lh3.googleusercontent.com/aida/AP1WRLuDYet-j5ThoRaRsRsBgjx_9dZ3-gY8TPyRVMusc_Gs80B8sbUVdI_hBe8fKIBLaBaQ5L_fH4_4R_Kekl3seWa0UTc-XNcdFkVV_uJbRd6cEfrDFq9BUPECV9yZ74U9BZOPMUKe7IkYugufyeAGx65znuCBa8fepcpiMHH4IXSpGJYSzkHTXKlLmLjJMYbX2RZ8njm6Zu8L-BWRj21k8k4irI_PMFik2lI_-ozgCTBhFYBs2sNSXEsM1hc"
    ),
    (
        "technical_architecture",
        "https://contribution.usercontent.google.com/download?c=CgthaWRhX2NvZGVmeBJ7Eh1hcHBfY29tcGFuaW9uX2dlbmVyYXRlZF9maWxlcxpaCiVodG1sXzAwMDY1NzFiZjJmMjcyM2IwNDVhZDlmOGM1MjllNWZjEgsSBxDelYfZ-xoYAZIBIwoKcHJvamVjdF9pZBIVQhMyOTkxOTk5NjI0NDM2MDE0ODk2&filename=&opi=89354086",
        "https://lh3.googleusercontent.com/aida/AP1WRLvk69CKydEx9V2rX-m4r5BbnepzwLdUwO3gRWZTlJSaxolQRRRs5GG5iKlFDN_HRbjrukykRV_cIVaLfl3w0w3PgSS9cmpVcouXWv0TsiQA-YS4qxalGU7yGsmGkQRI4_bXht6YfTy9YtOYSqdaGYqZ6Ct3AhIlNLW9yhmj1xwIHo_NBlVEZ9D_wgqjZMKkZ8hwb2_Uol-nDex-5V6GYp4ILg-yZF-r7Z6qXUE8pKk1aOKUprbPGtuOzu8"
    )
]

os.makedirs("stitch_downloads", exist_ok=True)
headers = {'User-Agent': 'Mozilla/5.0'}

for name, html_url, png_url in urls:
    print(f"Downloading {name}...")
    html_req = urllib.request.Request(html_url, headers=headers)
    with urllib.request.urlopen(html_req) as resp, open(f"stitch_downloads/{name}.html", "wb") as f:
        f.write(resp.read())
    
    png_req = urllib.request.Request(png_url, headers=headers)
    with urllib.request.urlopen(png_req) as resp, open(f"stitch_downloads/{name}.png", "wb") as f:
        f.write(resp.read())

print("All downloads complete!")
