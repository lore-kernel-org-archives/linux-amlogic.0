Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDF1606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 21:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=USIXu5BW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df5f0FLT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R71+ggkb4Ty1fBt1bZSFJI/ksDZSDNh2upX3Ay5XPjI=; b=USIXu5BWzgTUamTtdOg2k+/+YW
	MqAedN5MPnCyKxJt4xd/sdIOYMwFOIX1IQfD3KUzYhIEEpTpfmkvssIeO0ZyXZAVielogBfwGKou9
	omAGY1rX/jMZx/OZClhNn/ksLA5dyMSOKp5WsUHg4eBYT9DKAuMd8P1+D0XDIvEFo7m2gIkmgzXLE
	7kezIwxz2I9v+Z361ARfApb9xhrGluZ1Cyjk0+r+kGjcMVAFZuNfKlXYBpR4aUUaSW7C+YjWHGYcS
	nWJSsOcxLPW5Yca/mE2/scMPba6Rjq9RuUHXM3+eutTu2QTyBYUaz6PlakbQOKasnR2X8BQR1yaZt
	rBYUc/bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg764-0000000Badz-3F05;
	Tue, 22 Dec 2026 21:08:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg764-0000000Badm-1WdN
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 21:08:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A635A6020D;
	Tue, 22 Dec 2026 21:08:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311D71F000D9;
	Tue, 22 Dec 2026 21:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973715;
	bh=+FjNhpyQEl4LK8iW7sdyeSr6jW1j7yOGe8VQUib0djI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=df5f0FLT4sQ9BzbzllCOLGIY7pIivFe0NTbyxS5XWdUXZnBVdnX6SB3NniwBwfHHt
	 uHdlQyJOAlUfRRSTZrSf9KAH4by3OxbX+yKPQe9EQKCUtRsNMNN40O9djsf5uoRGnx
	 i71MJUjl6yqnSOK0IigMS5WNT96f4smByW/j+Cbm+bYz60Qpw25iNmqHNPcNm2AVT7
	 o8pLX8mIyJ0TCTezctDLrFx7U5U+F4mb0DuVAT8YTXOuSanoUxGnucu3ikhgsjitHR
	 m+c5ARy4k8l9tse4tRks1dnqoWV7pwmfmdcKViOyLI+vNs2CrP/+nr0mDSl4x31B3W
	 oHmSNc63FQG0Q==
Message-ID: <sashiko-outbox-285008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 04/13] clk: meson: gxbb: enable rate setting for
 HDMI PLL
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-4-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-4-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:08:34 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBjbGs6IG1lc29uOiBneGJi
OiByZWFkLW9ubHkgaGRtaV9wcmVkaXYgbGVhdmVzIFBMTCBwcmUtZGl2aWRlcgogIE4gdW5wcm9n
cmFtbWVkCi0gW0hpZ2hdIGNsazogbWVzb246IGd4YmI6IGhkbWlfcGxsIGluaXRfcmVncyBvbWl0
cyBISElfSERNSV9QTExfQ05UTAogIGNvbnRyb2wgYml0cwotLQoKY29tbWl0IDEwODJlMTM1ODgx
NDRkMTE0Y2Q2Y2FiZTNjYjIyNzUzYTcxZmRiYmEKQXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGlu
dXgta2VybmVsLWRldkBhbGllbC5mcj4KCmNsazogbWVzb246IGd4YmI6IGVuYWJsZSByYXRlIHNl
dHRpbmcgZm9yIEhETUkgUExMCgpUaGlzIGNvbW1pdCBzd2l0Y2hlcyB0aGUgR1hCQiBIRE1JIFBM
TCBEQ08gYW5kIGl0cyBvdXRwdXQgZGl2aWRlcnMgZnJvbQpyZWFkLW9ubHkgdG8gd3JpdGFibGUg
Y2xvY2sgb3BzLCBhZGRzIHRoZSBtdWx0aXBsaWVyIHJhbmdlLCBmcmFjX21vZGUsCmFuZCBpbml0
aWFsaXphdGlvbiByZWdpc3RlciBzZXF1ZW5jZSwgYW5kIGRyb3BzIENMS19TRVRfUkFURV9QQVJF
TlQgZnJvbQp0aGUgb3V0cHV0IGRpdmlkZXJzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsv
bWVzb24vZ3hiYi5jIGIvZHJpdmVycy9jbGsvbWVzb24vZ3hiYi5jCj4gaW5kZXggNjliYTA2YzM2
N2YyNC4uOWVkMzNjYTllOTZmMSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9tZXNvbi9neGJi
LmMKPiArKysgYi9kcml2ZXJzL2Nsay9tZXNvbi9neGJiLmMKPiBAQCAtMjMzLDYgKzIzMywxOSBA
QCBzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgZ3hiYl9oZG1pX3ByZWRpdiA9IHsKPiAgCX0sCj4g
IH07Cj4gIAo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IHBsbF9tdWx0X3JhbmdlIGd4YmJfaGRtaV9w
bGxfbXVsdF9yYW5nZSA9IHsKPiArCS5taW4gPSA1MywKPiArCS5tYXggPSAxMjMsCj4gK307Cj4g
Kwo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IHJlZ19zZXF1ZW5jZSBneGJiX2hkbWlfcGxsX2luaXRf
cmVnc1tdID0gewo+ICsJeyAucmVnID0gSEhJX0hETUlfUExMX0NOVEwyLCAuZGVmID0gMHgwMDAw
MDAwMCB9LAo+ICsJeyAucmVnID0gSEhJX0hETUlfUExMX0NOVEwzLCAuZGVmID0gMHgwZDVjNTA5
MSB9LAo+ICsJeyAucmVnID0gSEhJX0hETUlfUExMX0NOVEw0LCAuZGVmID0gMHg4MDFkYTcyYyB9
LAo+ICsJeyAucmVnID0gSEhJX0hETUlfUExMX0NOVEw1LCAuZGVmID0gMHg3MTQ4Njk4MCB9LAo+
ICsJeyAucmVnID0gSEhJX0hETUlfUExMX0NOVEw2LCAuZGVmID0gMHgwMDAwMGU1NSB9LAo+ICt9
OwoKW1NldmVyaXR5OiBIaWdoXQpEb2VzIGd4YmJfaGRtaV9wbGxfaW5pdF9yZWdzIG5lZWQgdG8g
aW5pdGlhbGl6ZSBISElfSERNSV9QTExfQ05UTCBhcyB3ZWxsPwoKQm90aCBHWEJCIHNlcXVlbmNl
cyBpbiBkcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fdmNsay5jCihtZXNvbl9oZG1pX3BsbF9z
ZXRfcGFyYW1zKCkgYW5kIG1lc29uX3ZlbmNpX2N2YnNfY2xvY2tfY29uZmlnKCkpIHNldApiaXQg
MjcgKDB4MDgwMDAwMDApIGFuZCBjbGVhciBiaXQgMjkgYW5kIGJpdHMgMjY6MTQgaW4gSEhJX0hE
TUlfUExMX0NOVEwuCm1lc29uX2Nsa19wbGxfe2luaXQsc2V0X3JhdGUsZW5hYmxlfSgpIG9ubHkg
dG91Y2ggcnN0LCBlbiwgYW5kIG0gdGhlcmUuCgpPbiBhIGNvbGQgYm9vdCB3aGVyZSB0aGUgYm9v
dGxvYWRlciBsZWZ0IHRoZSBIRE1JIFBMTCBkaXNhYmxlZCwgYml0IDI3CnN0YXlzIHVuc2V0IGFu
ZCBzdGFsZSBiaXRzIGluIGJpdCAyOSBvciBiaXRzIDI2OjE0IGFyZSBuZXZlciBjbGVhcmVkLApj
YXVzaW5nIG1lc29uX2Nsa19wbGxfZW5hYmxlKCkgdG8gZmFpbCB0byBsb2NrIHdpdGggLUVJTy4K
ClsgLi4uIF0KCj4gQEAgLTI2MCwxMCArMjc4LDE1IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21h
cCBneGJiX2hkbWlfcGxsX2RjbyA9IHsKPiAgCQkJLnNoaWZ0ICAgPSAyOCwKPiAgCQkJLndpZHRo
ICAgPSAxLAo+ICAJCX0sCj4gKwkJLnJhbmdlID0gJmd4YmJfaGRtaV9wbGxfbXVsdF9yYW5nZSwK
PiArCQkuaW5pdF9yZWdzID0gZ3hiYl9oZG1pX3BsbF9pbml0X3JlZ3MsCj4gKwkJLmluaXRfY291
bnQgPSBBUlJBWV9TSVpFKGd4YmJfaGRtaV9wbGxfaW5pdF9yZWdzKSwKPiArCQkuZmxhZ3MgPSBD
TEtfTUVTT05fUExMX1JPVU5EX0NMT1NFU1QgfAo+ICsJCQkgQ0xLX01FU09OX1BMTF9OT0lOSVRf
RU5BQkxFRCwKPiAgCX0sCj4gIAkuaHcuaW5pdCA9ICYoc3RydWN0IGNsa19pbml0X2RhdGEpewo+
ICAJCS5uYW1lID0gImhkbWlfcGxsX2RjbyIsCj4gLQkJLm9wcyA9ICZtZXNvbl9jbGtfcGxsX3Jv
X29wcywKPiArCQkub3BzID0gJm1lc29uX2Nsa19wbGxfb3BzLAo+ICAJCS5wYXJlbnRfaHdzID0g
KGNvbnN0IHN0cnVjdCBjbGtfaHcgKltdKSB7Cj4gIAkJCSZneGJiX2hkbWlfcHJlZGl2Lmh3Cj4g
IAkJfSwKPiBAQCAtMjcyLDcgKzI5NSw3IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBneGJi
X2hkbWlfcGxsX2RjbyA9IHsKPiAgCQkgKiBEaXNwbGF5IGRpcmVjdGx5IGhhbmRsZSBoZG1pIHBs
bCByZWdpc3RlcnMgQVRNLCB3ZSBuZWVkCj4gIAkJICogTk9DQUNIRSB0byBrZWVwIG91ciB2aWV3
IG9mIHRoZSBjbG9jayBhcyBhY2N1cmF0ZSBhcyBwb3NzaWJsZQo+ICAJCSAqLwo+IC0JCS5mbGFn
cyA9IENMS19HRVRfUkFURV9OT0NBQ0hFLAo+ICsJCS5mbGFncyA9IENMS19HRVRfUkFURV9OT0NB
Q0hFIHwgQ0xLX0lHTk9SRV9VTlVTRUQsCj4gIAl9LAo+ICB9OwoKW1NldmVyaXR5OiBIaWdoXQpD
YW4gZ3hiYl9oZG1pX3BsbF9kY28gcHJvZ3JhbSB0aGUgcHJlLWRpdmlkZXIgTiBpbiBISElfSERN
SV9QTExfQ05UTFsxMzo5XQp3aGlsZSBneGJiX2hkbWlfcHJlZGl2IHJlbWFpbnMgcmVhZC1vbmx5
PwoKZ3hiYl9oZG1pX3ByZWRpdiBzdGlsbCB1c2VzIGNsa19yZWdtYXBfZGl2aWRlcl9yb19vcHMg
d2l0aApDTEtfRElWSURFUl9BTExPV19aRVJPLCBhbmQgZ3hiYl9oZG1pX3BsbF9kY28gb21pdHMg
Q0xLX1NFVF9SQVRFX1BBUkVOVC4KV2hlbiBISElfSERNSV9QTExfQ05UTFsxMzo5XSBpcyAwIG9u
IGNvbGQgYm9vdCwgX2dldF9kaXYoKSByZXBvcnRzIDQ4IE1Iegp3aXRob3V0IHdyaXRpbmcgTiA9
IDEsIGNhdXNpbmcgbWVzb25fY2xrX3BsbF9lbmFibGUoKSB0byBmYWlsIHdpdGggLUVJTy4KCk1h
a2luZyBneGJiX2hkbWlfcHJlZGl2IHdyaXRhYmxlIHdpdGggYSB7IC52YWwgPSAxLCAuZGl2ID0g
MSB9IHRhYmxlIGFuZApDTEtfRElWSURFUl9JTlZBTElEX1pFUk8sIGFuZCBhZGRpbmcgQ0xLX1NF
VF9SQVRFX1BBUkVOVCB0bwpneGJiX2hkbWlfcGxsX2RjbyAoYXMgZ3hiYl9ncDBfcHJlZGl2IGFu
ZCBneGJiX2dwMF9wbGxfZGNvIGRvKSwgd291bGQgbGV0CkNDRiBwcm9ncmFtIE4gPSAxLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIyMi1hbWxfcGxsX2Nsb2NrLXY0LTAtZWEzNWU3NzA3ODAzQGFsaWVsLmZyP3BhcnQ9NAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
