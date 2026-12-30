Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD58F606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 12:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FXhaAdBB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PK/nNhzZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uhJ7pJiOaRABuaBGloDhGOGmj705p3vqyTPoAFpp2N0=; b=FXhaAdBB18az7HqOVZjJVa+YgV
	SaE6+z8WLeTvyBY/vB0rOqA63m/EYdqaiJh+idQMN4ViVSjA9RR8c8HJahwX3v7wg8GOmhLgVYYKW
	TcYH6WuYSO2uIPEcJfbdA7lS64eg9z1lbbfOkKxNDs0zfSUdVXPncCd/ozBsdRev6ggruSlYVDQK2
	V78OjD0vR1GcKZ0IAm5VvkIDc712iBWAbVoVZsJ3hNB/c+akFHFRE4zymOHwIS30wJUXViHnfe2z4
	0rNvEgLjvBlJQBHopRmTxP4UV8D4lUB3e9WquvGVDBQvfgQzEtTEjjV+kGWY8CsG8/co5l9Or7gfg
	DmZGtN0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisty-00000005cpR-2Yvr;
	Wed, 30 Dec 2026 12:35:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xistx-00000005cp2-1J40
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 12:35:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18937405D2;
	Wed, 30 Dec 2026 12:35:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4C31F000DB;
	Wed, 30 Dec 2026 12:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634133;
	bh=A73Bk+qHE7BxbN73HamTEqL1zGRuOTaNesYvAJrGNTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PK/nNhzZt6klau3cXCR8h3EOP3k7pKQMiDiGAnk4vWkf4z/v0QPRvsdc7LRkzkl8d
	 Gk0+QWnGyefaHOobZzPmc/JpCSCbW+rukuouMtH0x4xWDeFhGTT6hqNwwRSSRGdTo7
	 BtScv5ChW3jK+LU7pp1KA5Cvi8cCxPDVvGQmGJ4vcH13jMLOPZlK6YbqdAEZ8OU0Ih
	 PbRUvoRhsQPiwf0tAaVTgwxn3JCKx59ur+2Ghe+cnuejzvL0gGrY2ZFXEXqF/qm5GM
	 5kxe5Ckzto0PKL6zgAd+5vFm8WNalw4ByJDQ3J4scjMn2+WWuDjWZWEAn6vRFj1r4D
	 6EmI6ry4UNMyg==
Message-ID: <sashiko-outbox-292801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 11/16] clk: meson: g12a: Model the PLL
 pre-divider as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-11-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-11-d2400c9284d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 12:35:32 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogZzEy
YTogbWlzc2luZyBDTEtfU0VUX1JBVEVfUEFSRU5UIGJyZWFrcyBQQ0llIFBMTAogIHJhdGUgb3Bz
Ci0tCgpjb21taXQgZjc2MjkzNzM3YTUwODQwOWEzNmIxMzQzZGFmZmJkMmE0ODhmNzljOQpBdXRo
b3I6IEppYW4gSHUgPGppYW4uaHVAYW1sb2dpYy5jb20+CgpjbGs6IG1lc29uOiBnMTJhOiBNb2Rl
bCB0aGUgUExMIHByZS1kaXZpZGVyIGFzIGEgZGl2aWRlciBjbG9jawoKVGhpcyBjb21taXQgbW9k
ZWxzIHRoZSBHMTJBL0cxMkIvU00xIFBMTCBwcmUtZGl2aWRlcnMgYXMgc3RhbmRhbG9uZQpjbGtf
cmVnbWFwIGRpdmlkZXIgY2xvY2tzIGFuZCByZXBhcmVudHMgZWFjaCBQTEwgRENPIHRvIGl0cyBw
cmUtZGl2aWRlcgppbnN0ZWFkIG9mIHVzaW5nIHRoZSBkZWRpY2F0ZWQgbiBwYXJhbWV0ZXIuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9tZXNvbi9nMTJhLmMgYi9kcml2ZXJzL2Nsay9tZXNv
bi9nMTJhLmMKPiBpbmRleCBiZWVkNjEwZTRhODI1Li4xYmMyN2FmZjcxNDBjIDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvY2xrL21lc29uL2cxMmEuYwo+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL2cx
MmEuYwoKWyAuLi4gXQoKPiBAQCAtNjA5LDYgKzY5MywzMiBAQCBzdGF0aWMgc3RydWN0IGNsa19y
ZWdtYXAgZzEyYV9oaWZpX3BsbCA9IHsKPiAgCX0sCj4gIH07Cj4gIAo+ICtzdGF0aWMgc3RydWN0
IGNsa19yZWdtYXAgZzEyYV9wY2llX3ByZWRpdiA9IHsKPiArCS5kYXRhID0gJihzdHJ1Y3QgY2xr
X3JlZ21hcF9kaXZfZGF0YSl7Cj4gKwkJLm9mZnNldCA9IEhISV9QQ0lFX1BMTF9DTlRMMCwKPiAr
CQkuc2hpZnQJPSAxMCwKPiArCQkud2lkdGgJPSA1LAo+ICsJCS50YWJsZQk9IGcxMmFfcGxsX3By
ZWRpdl9kaXZfdGFibGUsCj4gKwkJLmZsYWdzCT0gQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPLAo+
ICsJfSwKPiArCS5ody5pbml0ID0gJihzdHJ1Y3QgY2xrX2luaXRfZGF0YSl7Cj4gKwkJLm5hbWUg
PSAicGNpZV9wcmVkaXYiLAo+ICsJCS5vcHMgPSAmY2xrX3JlZ21hcF9kaXZpZGVyX29wcywKPiAr
CQkucGFyZW50X2RhdGEgPSAmKGNvbnN0IHN0cnVjdCBjbGtfcGFyZW50X2RhdGEpIHsKPiArCQkJ
LmZ3X25hbWUgPSAieHRhbCIsCj4gKwkJfSwKPiArCQkubnVtX3BhcmVudHMgPSAxLAo+ICsJCS8q
Cj4gKwkJICogVGhlIFBDSWUgcHJlZGl2IHJlZ2lzdGVyIHJlYWRzIHplcm8gb24gcG93ZXItb24u
Cj4gKwkJICogQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIG1ha2VzIHRoZSBmaXJzdCByYXRlIHJl
dHVybiAwIEh6LAo+ICsJCSAqIHdoaWNoIGdldHMgY2FjaGVkIGJ5IENDRi4gVGhlIFBDSWUgUExM
IGVuYWJsZSBjYWxsYmFjawo+ICsJCSAqIGxhdGVyIHdyaXRlcyBhIHZhbGlkIG5vbi16ZXJvIGRp
dmlkZXIgdmFsdWUuIFVzZQo+ICsJCSAqIENMS19HRVRfUkFURV9OT0NBQ0hFIHRvIGF2b2lkIHN0
YWxlIGNhY2hlZCByYXRlLgo+ICsJCSAqLwo+ICsJCS5mbGFncyA9IENMS19HRVRfUkFURV9OT0NB
Q0hFLAo+ICsJfSwKPiArfTsKClsgLi4uIF0KCj4gQEAgLTY3NCw4ICs3NzksOCBAQCBzdGF0aWMg
c3RydWN0IGNsa19yZWdtYXAgZzEyYV9wY2llX3BsbF9kY28gPSB7Cj4gIAkuaHcuaW5pdCA9ICYo
c3RydWN0IGNsa19pbml0X2RhdGEpewo+ICAJCS5uYW1lID0gInBjaWVfcGxsX2RjbyIsCj4gIAkJ
Lm9wcyA9ICZtZXNvbl9jbGtfcGNpZV9wbGxfb3BzLAo+IC0JCS5wYXJlbnRfZGF0YSA9ICYoY29u
c3Qgc3RydWN0IGNsa19wYXJlbnRfZGF0YSkgewo+IC0JCQkuZndfbmFtZSA9ICJ4dGFsIiwKPiAr
CQkucGFyZW50X2h3cyA9IChjb25zdCBzdHJ1Y3QgY2xrX2h3ICpbXSkgewo+ICsJCQkmZzEyYV9w
Y2llX3ByZWRpdi5odwo+ICAJCX0sCj4gIAkJLm51bV9wYXJlbnRzID0gMSwKPiAgCX0sCgpbU2V2
ZXJpdHk6IE1lZGl1bV0KRG9lcyBvbWl0dGluZyBDTEtfU0VUX1JBVEVfUEFSRU5UIG9uIGcxMmFf
cGNpZV9wbGxfZGNvIGJyZWFrIHJhdGUKbmVnb3RpYXRpb24gYW5kIGNhY2hpbmcgZm9yIENMS0lE
X1BDSUVfUExMPwoKT24gcG93ZXItb24sIEhISV9QQ0lFX1BMTF9DTlRMMCByZWFkcyAwIHNvIGcx
MmFfcGNpZV9wcmVkaXYgY2FjaGVzIDAgSHouCldoZW4gdXNiM19wY2llX3BoeSBhcHBsaWVzIGl0
cyAxMDAgTUh6IGFzc2lnbmVkLWNsb2NrLXJhdGVzLApjbGtfY29yZV9pbml0X3JhdGVfcmVxKCkg
cGFzc2VzIHRoYXQgY2FjaGVkIDAgSHogdG8KbWVzb25fY2xrX2dldF9wbGxfcGFyZW50X3JhdGUo
KSwgd2hpY2ggcmV0dXJucyAtRUlOVkFMLgoKY2xrX2h3X3JvdW5kX3JhdGUoKSB0dXJucyAtRUlO
VkFMIGludG8gMCBIeiwgbWF0Y2hpbmcgdGhlIGNhY2hlZCAwIEh6CnJhdGUsIHNvIGNsa19jb3Jl
X3NldF9yYXRlX25vbG9jaygpIGJhaWxzIG91dCBlYXJseSByZXR1cm5pbmcgMCB3aXRob3V0CmNv
bmZpZ3VyaW5nIGcxMmFfcGNpZV9wbGxfb2Qgb3IgcmVmcmVzaGluZyBjYWNoZWQgcmF0ZXMuCgpD
TEtfR0VUX1JBVEVfTk9DQUNIRSBvbiBnMTJhX3BjaWVfcHJlZGl2IGRvZXMgbm90IGF2b2lkIHRo
aXMgYmVjYXVzZQpjbGtfY29yZV9nZXRfcmF0ZV9yZWNhbGMoKSBvbmx5IGNoZWNrcyB0aGUgZmxh
ZyBvbiB0aGUgcXVlcmllZCBjbG9jaywgbm90CmFuY2VzdG9ycy4gIEV2ZW4gYWZ0ZXIgbWVzb25f
Y2xrX3BjaWVfcGxsX2VuYWJsZSgpIHdyaXRlcyB0aGUgcmVnaXN0ZXIsCmNsa19nZXRfcmF0ZShD
TEtJRF9QQ0lFX1BMTCkgc3RheXMgMCBIeiBhbmQgY2xrX3NldF9yYXRlKCkgc3RpbGwgbm8tb3Bz
LgoKQWRkaW5nIENMS19TRVRfUkFURV9QQVJFTlQgdG8gZzEyYV9wY2llX3BsbF9kY28gbGV0cyBy
YXRlIGRldGVybWluYXRpb24KbmVnb3RpYXRlIGcxMmFfcGNpZV9wcmVkaXYgdG8gMjQgTUh6IChO
ID0gMSkuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjMwLW1lc29uX3JlZmFjdG9yX24tdjUtMC1kMjQwMGM5Mjg0ZDlAYW1sb2dp
Yy5jb20/cGFydD0xMQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtYW1sb2dpYwo=
