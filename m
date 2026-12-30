Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE65D606A6A1
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 12:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wr70zBxR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eweq+TP3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nJ8molwBtIeWqENryNB0MuX+FYIshZT6bLdlXq1iikY=; b=Wr70zBxRTQRRmJw/y+kYfUB6P8
	kXJGgrg+31aWmk2u1qaARw8EiZ0HPUUFjrArQFSLEzeVToWDBIpzFhTrLKy+umDR4J5mOcGnCHSED
	pAB4yPG9QpC9pGp1z+BKxne1dvvwhQvnZsjpWGREek/67+FviUVw5WHHxw6tRL46JU8Luq9u4ZEHw
	Hev3saxg6rETFqASu1PrNJZzYfEI+HM0qCKT0Q81l9/7Cfy4P8TpM/RiA7N0gBmmUJUkV6Fu18VEs
	Aw93DF0zfrXWAbkkwPc6eYz7vJZSWwz9aBCKqtTHgNzKmSQBTVZEfyAuEF6BaByVur+ah5rcAjyxM
	SO8hls9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisvC-00000005csr-3Qdu;
	Wed, 30 Dec 2026 12:36:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisvB-00000005csl-0wag
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 12:36:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8532460DF7;
	Wed, 30 Dec 2026 12:36:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE4E1F000DB;
	Wed, 30 Dec 2026 12:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634208;
	bh=wh1hYRWdd/s814dkMYDczx/t0X1bvanGUKGKCdUlcWc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eweq+TP36HxNWsMLtMnbDAVJGLEPLjodHQbCnOzSzPXAHSXHcr0OsYownJw4RMMbY
	 /cuKGF8cdzBYFl6Rm1lp5uVkMnrbHH1A1tCUzTsdCR6y1S5/bqXNATGVO0F00bHP71
	 2ixKS16ROU1VxHCiq/GoyFWBuoaxJ1EljRrPP4L/4HVX7GPS/AnxCTmUjdLMURtntV
	 mGVoPNKMeMEZXk5CFj2FS9b2VUcjleRVv5M1zmmu0l1NB1pSdLQWu5xaVPuX76pHOO
	 8PEr1bAvmFXjc7ATSU9LIBwfAV2kCHesyfo6RGTnOb3g20uPIHqJBr8i96B2uGRG5J
	 W2YqzfS0X20Fg==
Message-ID: <sashiko-outbox-292803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v5 12/16] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-meson_refactor_n-v5-12-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-12-d2400c9284d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 12:36:47 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogbWVz
b244Yjogc2luZ2xlLWVudHJ5IHByZWRpdiB0YWJsZXMgcmVwb3J0IDAgSHoKICBmb3IgdmFsaWQg
TgotLQoKY29tbWl0IDZkODFmMTg2MTdkNGY5OWU1NmU0NTFjMDExNDA5ZmNhYjljODQ2MGEKQXV0
aG9yOiBKaWFuIEh1IDxqaWFuLmh1QGFtbG9naWMuY29tPgoKY2xrOiBtZXNvbjogbWVzb244OiBN
b2RlbCB0aGUgUExMIHByZS1kaXZpZGVyIGFzIGEgZGl2aWRlciBjbG9jawoKVGhpcyBjb21taXQg
bW9kZWxzIHRoZSBNZXNvbjgvOGIvOG0yIEREUiwgZml4ZWQsIEhETUksIHN5cywgYW5kIGdwIFBM
TApwcmUtZGl2aWRlcnMgYXMgc2VwYXJhdGUgZGl2aWRlciBjbG9ja3MgYW5kIG1ha2VzIHRoZW0g
cGFyZW50cyBvZiB0aGVpcgpyZXNwZWN0aXZlIERDT3MgaW5zdGVhZCBvZiB1c2luZyB0aGUgUExM
IG4gcGFyYW1ldGVyLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvbWVzb24vbWVzb244Yi5j
IGIvZHJpdmVycy9jbGsvbWVzb24vbWVzb244Yi5jCj4gaW5kZXggYmMwMjljNmFiNjIyZC4uOTc0
OTQxZjdmNDY3YSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9tZXNvbi9tZXNvbjhiLmMKPiAr
KysgYi9kcml2ZXJzL2Nsay9tZXNvbi9tZXNvbjhiLmMKClsgLi4uIF0KCj4gQEAgLTE4NSwxNyAr
MTk3LDQyIEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBtZXNvbjhiX2ZpeGVkX3BsbCA9IHsK
PiAgCX0sCj4gIH07Cj4gIAo+ICsvKiBGb3JjZSB0aGUgcHJlLWRpdmlkZXIgYXQgMSB0byBtaW5p
bWl6ZSBQTEwgaml0dGVyICovCj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgY2xrX2Rpdl90YWJsZSBt
ZXNvbjhiX3BsbF9wcmVkaXZfZGl2X3RhYmxlW10gPSB7Cj4gKwl7IC52YWwgPSAxLCAuZGl2ID0g
MSB9LAo+ICsJeyAvKiBzZW50aW5lbCAqLyB9Cj4gK307Cj4gKwo+ICtzdGF0aWMgc3RydWN0IGNs
a19yZWdtYXAgbWVzb244Yl9oZG1pX3ByZWRpdiA9IHsKPiArCS5kYXRhID0gJihzdHJ1Y3QgY2xr
X3JlZ21hcF9kaXZfZGF0YSl7Cj4gKwkJLm9mZnNldCA9IEhISV9WSURfUExMX0NOVEwsCj4gKwkJ
LnNoaWZ0CT0gMTAsCj4gKwkJLndpZHRoCT0gNSwKPiArCQkudGFibGUJPSBtZXNvbjhiX3BsbF9w
cmVkaXZfZGl2X3RhYmxlLAo+ICsJCS5mbGFncwk9IENMS19ESVZJREVSX0lOVkFMSURfWkVSTywK
PiArCX0sCgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHRoZXNlIHNpbmdsZS1lbnRyeSBkaXZpZGVy
IHRhYmxlcyBjYXVzZSB2YWxpZCBib290LXRpbWUgcHJlLWRpdmlkZXIKc2V0dGluZ3MgdG8gcmVj
YWxjdWxhdGUgYXMgMCBIej8KCldpdGggQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIHNldCwgZGl2
aWRlcl9yZWNhbGNfcmF0ZSgpIHJldHVybnMgMCB3aGVuZXZlcgpfZ2V0X3RhYmxlX2RpdigpIGRv
ZXMgbm90IGZpbmQgdGhlIHJlZ2lzdGVyIHZhbHVlIGluIHRoZSB0YWJsZSwgd2hlcmVhcwptZXNv
bl9jbGtfcGxsX3JlY2FsY19yYXRlKCkgcHJldmlvdXNseSBkZWNvZGVkIGFsbCA1LWJpdCB2YWx1
ZXMgMS4uMzEuCgpJZiB0aGUgYm9vdGxvYWRlciBsZWF2ZXMgbWVzb244Yl9oZG1pX3ByZWRpdiBv
ciBtZXNvbjhiX3N5c19wcmVkaXYgd2l0aCBhCnByZS1kaXZpZGVyIG90aGVyIHRoYW4gMSAob3Ig
bWVzb244bTJfZ3BfcHJlZGl2IHdpdGggYSB2YWx1ZSBvdGhlciB0aGFuIDMpLAp0aGUgUExMIGFu
ZCBkb3duc3RyZWFtIGNsb2NrcyBzdWNoIGFzIGNwdV9jbGsgcmVwb3J0IDAgSHogdW50aWwKY2xr
X3NldF9yYXRlKCkgaXMgY2FsbGVkLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIzMC1tZXNvbl9yZWZhY3Rvcl9uLXY1LTAtZDI0
MDBjOTI4NGQ5QGFtbG9naWMuY29tP3BhcnQ9MTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFt
bG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
