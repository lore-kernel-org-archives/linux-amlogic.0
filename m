Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A400606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 18:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1DHp1E8h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnAIhcP1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tpdJZuMoeWGtI1B/a8ZWx3j4mykSTOl+ljgFvf1J1bI=; b=1DHp1E8huo4q6GLzFitGyBNfmD
	DovifYxtTFXNqTijrMhVw1LoMcCnoZSKyVZA6sme83Gq+t35L6r4EifR4jgfhrMuGmhRyNYkzbeu6
	7sPjvUrc+QoHE6Ghjc714xXvukLYCHhfPNsVtbXwlvWmSSJhduMxPI0x3hjuKLA9ERD6wEkxUQQiM
	s8wVzI/1MSn2LgKonmYswYO0um71P9D+pOn5ZwAU+V8RoHcTFi2qx3kzKAwu5TvudIZfCyqTuBBa4
	qgxUntopiNJZ/uBQrDKFAf0B2RRGus4FE2h1MtSVfIeljVvb0XEQq0pddRrY1Ce8z+RzexNEJ5Mlh
	oHMWgluw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGMq-000000008Tf-3xQk;
	Thu, 17 Dec 2026 18:38:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGMp-000000008TF-1aix
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 18:38:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25000414C4;
	Thu, 17 Dec 2026 18:38:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70861F000DD;
	Thu, 17 Dec 2026 18:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532695;
	bh=JE9Atb9D2BLEXxZZdntYtkTa047y0FsWfN+HMW915nc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnAIhcP1MwpZZ1e5ITRC52YTuj7jsWrDDgEukNXoSnJ1BVBxXQnI90v1CbOIKztzq
	 s+PajHsG4an4Nn/piyTeq54WrWOAwR+VJo7nJXCTaq2mKyaacpMW/Q+Azb3NiMy0t5
	 k/jURcaHgnU3MfxGiLKRSMCG/plnql5830Jgx1ROdXyBHom9BhSycEBlAH4eqftP7e
	 amXjeaK2Vx9H7lzMu5WdDwY+dkN5zcVeQiib+FJ3032UbB17/p++ravymcyWWSoQii
	 ceQzqwwdi5MmSJ4KPYBhycosj7fRS25r56DEK+xQrPGpA79TFQwYN9psbBusuYAIBV
	 rvrTmI83mrMWg==
Message-ID: <sashiko-outbox-275930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 09/11] clk: meson: pll: add optional prepare_lock
 callback
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-9-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-9-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:38:14 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogbWVzb246IHBs
bDogcHJlcGFyZV9sb2NrKCkgb21pdHRlZCBmcm9tCiAgbWVzb25fY2xrX3BsbF9lbmFibGUoKQot
IFtMb3ddIGNsazogbWVzb246IHBsbDogY29tbWl0IG1lc3NhZ2UgY29udHJhZGljdHMKICBfX21l
c29uX2Nsa19wbGxfc2V0X3JhdGUoKQotLQoKY29tbWl0IDY0MjFmMzQwN2NjOTkzNDY0MjcyYjRk
ZTkwNGQ1OTljOWEzMWRlYTMKQXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRl
dkBhbGllbC5mcj4KCmNsazogbWVzb246IHBsbDogYWRkIG9wdGlvbmFsIHByZXBhcmVfbG9jayBj
YWxsYmFjawoKVGhpcyBjb21taXQgYWRkcyBhbiBvcHRpb25hbCBwcmVwYXJlX2xvY2soKSBjYWxs
YmFjayB0byBzdHJ1Y3QKbWVzb25fY2xrX3BsbF9kYXRhIGFuZCBjYWxscyBpdCBmcm9tIF9fbWVz
b25fY2xrX3BsbF9zZXRfcmF0ZSgpIGFmdGVyCnByb2dyYW1taW5nIHRoZSBtdWx0aXBsaWVyIGFu
ZCBmcmFjdGlvbmFsIHBhcmFtZXRlcnMuCgo+IEFkZCBhbiBvcHRpb25hbCBwcmVwYXJlX2xvY2so
KSBjYWxsYmFjayB0byBzdHJ1Y3QgbWVzb25fY2xrX3BsbF9kYXRhLAo+IGludm9rZWQgaW4gbWVz
b25fY2xrX3BsbF9zZXRfcmF0ZSgpIHJpZ2h0IGFmdGVyIHByb2dyYW1taW5nIG0sIG4gYW5kCj4g
ZnJhYywgYW5kIGJlZm9yZSBlbmFibGluZy9sb2NraW5nIHRoZSBQTEwuCgpbU2V2ZXJpdHk6IExv
d10KSXMgdGhpcyBkZXNjcmlwdGlvbiBhY2N1cmF0ZT8gIF9fbWVzb25fY2xrX3BsbF9zZXRfcmF0
ZSgpIGhhcyBubyBuCnBhcmFtZXRlciAoaXQgb25seSBwcm9ncmFtcyBtLCBmcmFjLCBhbmQgZnJh
Y19tb2RlKSwgYW5kCnBsbC0+cHJlcGFyZV9sb2NrKCkgaXMgY2FsbGVkIGJlZm9yZSB0aGUgIWVu
YWJsZWQgZWFybHkgcmV0dXJuLCBzbyBpdAphbHNvIHJ1bnMgd2hlbiB0aGUgUExMIGlzIHN0b3Bw
ZWQgYW5kIGlzIG5vdCBiZWluZyBlbmFibGVkIG9yIGxvY2tlZC4KClsgLi4uIF0KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYyBiL2RyaXZlcnMvY2xrL21lc29uL2Ns
ay1wbGwuYwo+IGluZGV4IDBmNzI5YWMxZjlkYTEuLmQyMzNiODE4ODdhOTIgMTAwNjQ0Cj4gLS0t
IGEvZHJpdmVycy9jbGsvbWVzb24vY2xrLXBsbC5jCj4gKysrIGIvZHJpdmVycy9jbGsvbWVzb24v
Y2xrLXBsbC5jCj4gQEAgLTUwMCw2ICs1MDAsOSBAQCBzdGF0aWMgaW50IF9fbWVzb25fY2xrX3Bs
bF9zZXRfcmF0ZShzdHJ1Y3QgY2xrX2h3ICpodywgdW5zaWduZWQgbG9uZyByYXRlLAo+ICAJCQlt
ZXNvbl9wYXJtX3dyaXRlKGNsay0+bWFwLCAmcGxsLT5mcmFjX21vZGUsICEhZnJhYyk7Cj4gIAl9
Cj4gIAo+ICsJaWYgKHBsbC0+cHJlcGFyZV9sb2NrKQo+ICsJCXBsbC0+cHJlcGFyZV9sb2NrKGNs
aywgbSwgZnJhYyk7Cj4gKwo+ICAJLyogSWYgdGhlIHBsbCBpcyBzdG9wcGVkLCBiYWlsIG91dCBu
b3cgKi8KPiAgCWlmICghZW5hYmxlZCkKPiAgCQlyZXR1cm4gMDsKCltTZXZlcml0eTogTWVkaXVt
XQpTaG91bGQgcGxsLT5wcmVwYXJlX2xvY2soKSBiZSBjYWxsZWQgZnJvbSBtZXNvbl9jbGtfcGxs
X2VuYWJsZSgpIGluc3RlYWQKb2Ygb25seSBfX21lc29uX2Nsa19wbGxfc2V0X3JhdGUoKT8KCklm
IHRoZSBQTEwgaXMgZGlzYWJsZWQgYXQgaW5pdCB0aW1lLCBtZXNvbl9jbGtfcGxsX2luaXQoKSB3
cml0ZXMgdGhlCnN0YXRpYyBpbml0X3JlZ3MgZGVmYXVsdHMgd2hpbGUgbGVhdmluZyB0aGUgaGFy
ZHdhcmUgbSBhbmQgZnJhYyB2YWx1ZXMKaW50YWN0LgoKV2hlbiBhIGNvbnN1bWVyIGxhdGVyIGNh
bGxzIGNsa19zZXRfcmF0ZSgpIGZvciB0aGF0IHNhbWUgcmF0ZSBmb2xsb3dlZCBieQpjbGtfcHJl
cGFyZV9lbmFibGUoKSwgY2xrX2NvcmVfc2V0X3JhdGVfbm9sb2NrKCkgcmV0dXJucyBlYXJseSB3
aXRob3V0CmNhbGxpbmcgc2V0X3JhdGUoKS4gIG1lc29uX2Nsa19wbGxfZW5hYmxlKCkgdGhlbiB0
cmllcyB0byBsb2NrIHRoZSBQTEwKd2l0aCBtaXNtYXRjaGVkIGxvb3Agc2V0dGluZ3MsIHdoaWNo
IGNhbiB0aW1lIG91dCB3aXRoIC1FSU8uCgpDYWxsaW5nIHBsbC0+cHJlcGFyZV9sb2NrKCkgZnJv
bSBtZXNvbl9jbGtfcGxsX2VuYWJsZSgpIHdoaWxlIHRoZSBQTEwgaXMKaGVsZCBpbiByZXNldCwg
cmVhZGluZyB0aGUgY3VycmVudCBtIGFuZCBmcmFjIGZyb20gaGFyZHdhcmUsIHdvdWxkIGVuc3Vy
ZQpldmVyeSBsb2NrIGF0dGVtcHQgdXNlcyBtYXRjaGluZyBsb29wIHBhcmFtZXRlcnMgYW5kIGF2
b2lkIHJ1bm5pbmcgdGhlCmNhbGxiYWNrIG9uIGEgc3RvcHBlZCBQTEwgdGhhdCBpcyBub3QgYmVp
bmcgbG9ja2VkLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIxNy1hbWxfcGxsX2Nsb2NrLXYzLTAtYTRhNzNkNWE4ZDlhQGFsaWVs
LmZyP3BhcnQ9OQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
YW1sb2dpYwo=
