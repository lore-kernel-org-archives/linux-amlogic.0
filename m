Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04462606A33A
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 15:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fzZy57PH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=v7HJW9pA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:CC:To:Subject:
	From:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gqNcB2byjlmdtXmt3Ogw5PE8UFxH/tqd7y1Ev/2/dhw=; b=fzZy57PHKI/DB2XlpihzPYolPH
	wvzFX0T87njz13WnkhSHhM1IBpW9VeHK6MhUFgblNpRsVlHmTsjulT8sTbcCaRCE41nXazylBQuAe
	RT3P0cLpWRLJ5tSP/p4d76vch4/AAZUrO7wimTSTHbsT+oCr9DdIc5pn2o6u9IzVq3aceCZCBhpzf
	Nwwm5A92b6RAzQww6eHwQ1RgmeTPlGW8V0wqELOGwE6SaxBxVPCaS0w7AT5JDEFGVqzk70KnKHYE2
	wmnA2RFmoZjJrz3Ctz8TkP8zmAqsgMJO9ImVtVDsOa69/RPFNd2sgMvB2mtMb29367/3QVYWm+vDi
	B6plsQJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7ij-0000000807M-0qru;
	Mon, 14 Dec 2026 15:12:09 +0000
Received: from 5.mo545.mail-out.ovh.net ([46.105.46.236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7if-0000000805b-2LaA
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 15:12:07 +0000
Received: from ex.mail.ovh.net (unknown [10.111.182.86])
	by mo545.mail-out.ovh.net (Postfix) with SMTP id 4jp3Yp3Hb1zB5pj;
	Mon, 14 Dec 2026 15:11:58 +0000 (UTC)
Message-ID: <848a712e-c957-4bbd-a278-96c7eead57bb@aliel.fr>
Date: Mon, 14 Dec 2026 16:11:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH RFC/RFT v2 04/18] clk: meson: gxbb: enable rate setting
 for HDMI PLL
To: Chuan Liu <chuan.liu@amlogic.com>
CC: <linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>, <devicetree@vger.kernel.org>, Neil
 Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Kevin
 Hilman <khilman@baylibre.com>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jian Hu <jian.hu@amlogic.com>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-4-e23b60e8a3d8@aliel.fr>
 <c786ce18-b296-4908-9e39-9fdd03d55ef3@amlogic.com>
Content-Language: en-US
In-Reply-To: <c786ce18-b296-4908-9e39-9fdd03d55ef3@amlogic.com>
X-ClientProxiedBy: CAS7.indiv.local (172.16.1.7) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797261118; h=from:to:subject:date;
 bh=/JNpKHud3Y5c/uQPMiz68CUwh8XjV9P6g71jlafshdI=;
 b=v7HJW9pAyE98eFHX+GGAJSmA0n4iZrcH4G25tJ3TBxzUzkisCHkDR4crVjNm0M//jK1fxCJqy9621jaI4CA84DWe/KJcxovkmI40wwrI4iagsHa1Uv6vf5sWcGhtfBQQiXpEmAvfbhD5DuYiFd3UgROqlolRRjKzTcayHHNegFwrY/+D8ES4fThDgVDVX3rABkUw/H9IxuTu3sZSLSGsW3V4xe2YwazB3nrSr8gB5Ic7DUfK1ZPKmjTCS9g+kVmPN+uBNKNerG2Hec0W67bjigJk6X9lvq0ehsquRJq61jB9Yridp8HvAxODNJOF7pRQ26adTuPdwH45/lYM5lIy1w==
x-ovh-tracer-id: 522136084394413550
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGCMuz7nK50TLwOtXpMflkIQfBlgmAfOJK4l97eWyWIYh7sl9Fsi3BvVirSdpKfrMDQF07X5UbfVgailDn0JBN4Fxd1a4RrKHC+rW1G4wMN1JgWsbru/QY2h6f7Wr3F0rUkbVOp5FBupSYEvAJIzqW5JGDsvV9FHjSALYg9h254H7LsSwEZJM0Of0ckWuFVIWnjMc4L8gnCpwFF2cgkaRJtHn2DkD5GlhvSs6g1lbtdtUkUSAicSbR13kW2bJheIPlQVrG2xFvq9KGPACzHmRtWPZPomokG8CblFUIBDwekBWPKplR8Rfb+w4admzww+Y+igJ6m3/y4pfsE6YNW7yMamlNOnU1qRadGmC+/p2yH2Vul91LrP/JbJgDk+7cwdvgp6K6K28KRknraUohaBo7Sd3Wm412at2yuywL/fgdEg+38ZRH4RuRv7SqgBQnK4uKknl0A3LU8Hq2WVTtP5DVJen5jXbAZdZgSHcc8mwGTtkKR4faUc/4C2k3sWntGgs+Sk3vVPUkPGtFl9n5hMr3d9e/rwJ3NKzBJzPrs8/daPMzvkOkIuwvNWgvNvcdi/E2/itrLXbxAZ+r+rIyiHYy0yjCaIxGGniiCR7zv5BQcka/tGH+OvOU8NzEtVCVWCkuxRVsBhWKoFpBlCJQWr1LT7r9j4QOQ03fG9xMZgUQwFA
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_071205_735918_1709A733 
X-CRM114-Status: GOOD (  15.72  )
X-Spam-Score: -1.7 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTQvMjYgMTU6MTIsIENodWFuIExpdSB3cm90ZToKCkhpIENodWFuLAoKVGhhbmsgeW91
IGZvciB5b3VyIGZlZWRiYWNrIGFuZCB5b3VyIGhlbHAgb24gdGhpcyBzZXJpZXMuCgo+IEhpIFJv
bmFsZCwKPiAKPiBPbiAxMi8xMy8yMDI2IDQ6NDUgQU0sIFJvbmFsZCBDbGF2ZWF1IHdyb3RlOgo+
PiBDdXJyZW50bHksIHRoZSBHWEJCIEhETUkgUExMIGFuZCBpdHMgb3V0cHV0IGRpdmlkZXJzIGFy
ZSByZWdpc3RlcmVkCj4+IHdpdGggcmVhZC1vbmx5IG9wZXJhdGlvbnMsIGxlYXZpbmcgSERNSSBj
bG9jayBjb25maWd1cmF0aW9uIHRvIHRoZQo+PiBkaXNwbGF5IGRyaXZlciB2aWEgZGlyZWN0IHJl
Z2lzdGVyIHdyaXRlcy4KPj4KPj4gQ29uZmlndXJlIHRoZSBtdWx0aXBsaWVyIHJhbmdlLCBpbml0
aWFsaXphdGlvbiByZWdpc3RlciBzZXF1ZW5jZSwgYW5kCj4+IGBmcmFjX21vZGVgIHBhcmFtZXRl
ciBmb3IgYGd4YmJfaGRtaV9wbGxfZGNvYCwgYW5kIHN3aXRjaCBpdCBhbG9uZyB3aXRoCj4+IHRo
ZSBgaGRtaV9wbGxfb2RgLCBgaGRtaV9wbGxfb2QyYCwgYW5kIGBoZG1pX3BsbGAgZGl2aWRlcnMg
ZnJvbSByZWFkLW9ubHkKPj4gdG8gcmVhZC13cml0ZSBjbG9jayBvcHMuCj4+Cj4+IEFsc28gZHJv
cCBgQ0xLX1NFVF9SQVRFX1BBUkVOVGAgZnJvbSB0aGUgb3V0cHV0IGRpdmlkZXJzIHNvIHRoZXkg
Y2FuCj4+IHNjYWxlIGluZGVwZW5kZW50bHkgd2l0aG91dCBhbHdheXMgcHJvcGFnYXRpbmcgcmF0
ZSBjaGFuZ2VzIHVwIHRvIHRoZQo+PiBEQ08uCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IFJvbmFsZCBD
bGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgo+PiAtLS0KPj4gwqAgZHJpdmVycy9j
bGsvbWVzb24vZ3hiYi5jIHwgMzcgKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0t
LQo+PiDCoCAxIGZpbGUgY2hhbmdlZCwgMjkgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkK
Pj4KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYyBiL2RyaXZlcnMvY2xr
L21lc29uL2d4YmIuYwo+PiBpbmRleCA2OWJhMDZjMzY3ZjIuLmUzM2QzNTUwNTY5MiAxMDA2NDQK
Pj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vZ3hiYi5jCj4+ICsrKyBiL2RyaXZlcnMvY2xrL21l
c29uL2d4YmIuYwo+PiBAQCAtMjMzLDYgKzIzMywxOCBAQCBzdGF0aWMgc3RydWN0IGNsa19yZWdt
YXAgZ3hiYl9oZG1pX3ByZWRpdiA9IHsKPj4gwqDCoMKgwqDCoCB9LAo+PiDCoCB9Owo+PiDCoCAr
c3RhdGljIGNvbnN0IHN0cnVjdCBwbGxfbXVsdF9yYW5nZSBneGJiX2hkbWlfcGxsX211bHRfcmFu
Z2UgPSB7Cj4+ICvCoMKgwqAgLm1pbiA9IDUzLAo+PiArwqDCoMKgIC5tYXggPSAxMjMsCj4gCj4g
Q291bGQgeW91IHNoYXJlIHdoZXJlIHlvdSBnb3QgdGhpcyBwYXJhbWV0ZXIgZnJvbT8gSSBtYXkg
bm90IGJlIHZlcnkKPiBmYW1pbGlhciB3aXRoIHRoZSBiYWNrZ3JvdW5kIG9mIHRoZXNlIG9sZGVy
IFNvQ3MsIGJ1dCB0aGUgaW5mb3JtYXRpb24gSQo+IGhhdmUgc2hvd3MgdGhhdCB0aGUgSERNSV9Q
TExfRENPIGZyZXF1ZW5jeSByYW5nZSBjb25zdHJhaW50IGZvciBHWEJCIGFuZAo+IEdYTCBpcyAz
IEdIeiB0byA2IEdIei4gQ29udmVydGVkIGhlcmUsIGl0IHNob3VsZCBiZToKPiDCoCAubWluID0g
MTI1LAo+IMKgIC5tYXggPSAyNTAsIC8qIEhETUkgUExMIHN1cHBvcnRzIGZyYWN0aW9uYWwsIHNv
IDI0OSBtaWdodCBiZSBtb3JlCj4gYXBwcm9wcmlhdGUgaGVyZSAqLwo+IAoKVGhlIHZhbHVlcyBj
b21lIGZyb20gbWVzb25faGRtaV9wbGxfdmFsaWRhdGVfcGFyYW1zKCkgaW4gdGhlIERSTSBkcml2
ZXIsCndoZXJlIHRoZXkgYXJlIGRvY3VtZW50ZWQgYXMgImVtcGlyaWMgc3VwcG9ydGVkIG1pbi9t
YXggZGl2aWRlcnMiLiBPbgpHWEJCLCB0aGUgRENPIHBhcmVudCBpbiBDQ0YgaXMgaGRtaV9wcmVk
aXYsIGZlZCBieSBoZG1pX3BsbF9wcmVfbXVsdAooZml4ZWQgZmFjdG9yIHgyIG9uIHRoZSAyNCBN
SHogeHRhbCksIHNvIHRoZSBEQ08gaW5wdXQgaXMgNDggTUh6LCB3aGljaAptYXRjaGVzIG1lc29u
X2hkbWlfcGxsX2dldF9tKCkgKCJUaGUgR1hCQiBQTEwgaGFzIGEgLzIgcHJlLW11bHRpcGxpZXIi
KS4KNTMuLjEyMyB0aGVyZWZvcmUgZ2l2ZXMgMi41NC4uNS45MCBHSHouIE9uIEdYTCB0aGVyZSBp
cyBubwpwcmUtbXVsdGlwbGllciwgdGhlIHBhcmVudCBpcyB0aGUgMjQgTUh6IHh0YWwsIGFuZCB0
aGUgRFJNIHJhbmdlIGlzCjEwNi4uMjQ3ICgyLjU0Li41LjkzIEdIeikuCgo+PiArfTsKPj4gKwo+
PiArc3RhdGljIGNvbnN0IHN0cnVjdCByZWdfc2VxdWVuY2UgZ3hiYl9oZG1pX3BsbF9pbml0X3Jl
Z3NbXSA9IHsKPj4gK8KgwqDCoCB7IC5yZWcgPSBISElfSERNSV9QTExfQ05UTDMsIC5kZWYgPSAw
eDBkNWM1MDkxIH0sCj4+ICvCoMKgwqAgeyAucmVnID0gSEhJX0hETUlfUExMX0NOVEw0LCAuZGVm
ID0gMHg4MDFkYTcyYyB9LAo+PiArwqDCoMKgIHsgLnJlZyA9IEhISV9IRE1JX1BMTF9DTlRMNSwg
LmRlZiA9IDB4NzE0ODY5ODAgfSwKPj4gK8KgwqDCoCB7IC5yZWcgPSBISElfSERNSV9QTExfQ05U
TDYsIC5kZWYgPSAweDAwMDAwZTU1IH0sCj4gCj4gQWxzbyB0aGUgZGVmYXVsdCB0aW1pbmcgb2Yg
UExMIGNvbmZpZ3VyYXRpb24gaGVyZSBpcyBkaWZmZXJlbnQgZnJvbSB0aGUKPiBkb2N1bWVudGF0
aW9uIEkgZ290Lgo+IAoKVGhlIHZhbHVlcyBjb21lIGZyb20gbWVzb25faGRtaV9wbGxfc2V0X3Bh
cmFtcygpIGFuZCBhcmUgdGhlIHNhbWUgaW4KbWVzb25fdmVuY2lfY3Zic19jbG9ja19jb25maWco
KS4KCi0tIApCZXN0IHJlZ2FyZHMsClJvbmFsZAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
