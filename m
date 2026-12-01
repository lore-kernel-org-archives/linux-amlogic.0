Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4240E606A33A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 09:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GPyPxWOn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPKjd6Pu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8YcKUEPrFjG64e7kwky/W+3HWTJ3nIeuI2JFnhSt6nw=; b=GPyPxWOnKHj7umqlm6OOLgYLZp
	Q2xZll4c5g0HfNjfR+9Jbg4YcvaMFPCDdbvvigkuWb4RcwSxqsWe29p7XZW5cfiQyk69co6Uwhzy8
	0okSELeBB+LfAe7YcXXHtx1n4VMheKdt28SYRSuQQu4UL0Zu5mxk94JHoYZvHsRuXFIgA9px3zMi6
	csVgFv2YiplqV9Pr8NbB7JlKgeUmHzXami+OEhpPyPxK7WxtLjGXa3gnzGjOYhVJMukGJwjTxOMmD
	KCBMJFQk4F2eoIPoVBQ1yLxE4Cth6Fo+ePn2i6JfJu5jw38eareZ3mWp6YWnyEjTzINZSVCVNBDYi
	j0L/Spkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK9p-00000007CEQ-31gQ;
	Tue, 01 Dec 2026 09:28:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK9n-00000007CDp-0Jre
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 09:28:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3613060D72;
	Tue,  1 Dec 2026 09:28:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94E381F00893;
	Tue,  1 Dec 2026 09:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117293;
	bh=dt6A80aakHbdvGSMy4xJJ1C4W+VHLL5CFsNPvPpKByc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WPKjd6PuiKhjha6j3huf4RnPM7QjtpgJSgDsc44hHkuthjzwTxXuCFPtgQULqw0+C
	 ZZkHfZTHUYMbOwiV0Rg7Em4cQF6OAOoQZOO2Uk/Cy4OwHcE3zWZ5r8Yymchli+aELW
	 5qj7yjl7bNuiy6wP6Kg+w2Gjw/TlqP9OgavPdrxI7as7VD5XOC6QwhDjAh9cj8CHEy
	 011gTzQt4wtmUWbmFWVajPD/uwzJcr8YU9I3Cq3ISarV5s4egFPiSote4Q3SSXw9fM
	 Pf9AzeLEInKAJOQzxiyN7gfZNV2arve5Cn1hGadjOrmYKQfhOJkPjLMCbaSJt7Nko0
	 c3LTVe/SWLGTQ==
Message-ID: <sashiko-outbox-242976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC RFT v3 13/13] clk: meson: pll: Remove the dedicated
 n parameter
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
Date: Tue, 01 Dec 2026 09:28:13 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogbWVz
b244YjogbXVsdGlwbGllciA1OSBkcm9wcGVkIGZyb20KICBtZXNvbjhiX2hkbWlfcGxsX211bHRf
dGFibGUKLS0KCmNvbW1pdCBlYTUyNjQ5NzlmMDY5MzA3ZjI3NmNiYjIyZmVmMjk4YWYzZDAzNzMw
CkF1dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KCmNsazogbWVzb246IHBsbDog
UmVtb3ZlIHRoZSBkZWRpY2F0ZWQgbiBwYXJhbWV0ZXIKClRoaXMgY29tbWl0IHJlbW92ZXMgdGhl
IGRlZGljYXRlZCBQTEwgcHJlLWRpdmlkZXIgcGFyYW1ldGVyIG4gZnJvbSBzdHJ1Y3QKbWVzb25f
Y2xrX3BsbF9kYXRhLCBuZWdvdGlhdGVzIHRoZSBwYXJlbnQgcmF0ZSBpbgptZXNvbl9jbGtfcGxs
X2RldGVybWluZV9yYXRlKCksIGFuZCBjb252ZXJ0cyB0aGUgUExMIHBhcmFtZXRlciB0YWJsZXMg
dG8KMC10ZXJtaW5hdGVkIG11bHRpcGxpZXIgYXJyYXlzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9jbGsvbWVzb24vbWVzb244Yi5jIGIvZHJpdmVycy9jbGsvbWVzb24vbWVzb244Yi5jCj4gaW5k
ZXggYWUyYmFiNTAxNTk3Ni4uOWExNjVjOGNkNWIzNSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Ns
ay9tZXNvbi9tZXNvbjhiLmMKPiArKysgYi9kcml2ZXJzL2Nsay9tZXNvbi9tZXNvbjhiLmMKClsg
Li4uIF0KCj4gQEAgLTI1NywyNiArMjM2LDggQEAgc3RhdGljIGNvbnN0IHN0cnVjdCByZWdfc2Vx
dWVuY2UgbWVzb244Yl9oZG1pX3BsbF9pbml0X3JlZ3NbXSA9IHsKPiAgCXsgLnJlZyA9IEhISV9W
SUQyX1BMTF9DTlRMMiwJLmRlZiA9IDB4MDQzMGE4MDAgfSwKPiAgfTsKPiAgCj4gLXN0YXRpYyBj
b25zdCBzdHJ1Y3QgcGxsX3BhcmFtc190YWJsZSBtZXNvbjhiX2hkbWlfcGxsX3BhcmFtc190YWJs
ZVtdID0gewo+IC0JUExMX1BBUkFNUyg0MCwgMSksCj4gLQlQTExfUEFSQU1TKDQyLCAxKSwKPiAt
CVBMTF9QQVJBTVMoNDQsIDEpLAo+IC0JUExMX1BBUkFNUyg0NSwgMSksCj4gLQlQTExfUEFSQU1T
KDQ5LCAxKSwKPiAtCVBMTF9QQVJBTVMoNTIsIDEpLAo+IC0JUExMX1BBUkFNUyg1NCwgMSksCj4g
LQlQTExfUEFSQU1TKDU2LCAxKSwKPiAtCVBMTF9QQVJBTVMoNTksIDEpLAo+IC0JUExMX1BBUkFN
Uyg2MCwgMSksCj4gLQlQTExfUEFSQU1TKDYxLCAxKSwKPiAtCVBMTF9QQVJBTVMoNjIsIDEpLAo+
IC0JUExMX1BBUkFNUyg2NCwgMSksCj4gLQlQTExfUEFSQU1TKDY2LCAxKSwKPiAtCVBMTF9QQVJB
TVMoNjgsIDEpLAo+IC0JUExMX1BBUkFNUyg3MSwgMSksCj4gLQlQTExfUEFSQU1TKDgyLCAxKSwK
PiAtCXsgLyogc2VudGluZWwgKi8gfQo+IC19Owo+ICtzdGF0aWMgY29uc3QgdW5zaWduZWQgaW50
IG1lc29uOGJfaGRtaV9wbGxfbXVsdF90YWJsZVtdID0geyA0MCwgNDIsIDQ0LCA0NSwgNDksIDUy
LCA1NCwgNTYsIDYwLAo+ICsJCQkJCQkJICAgIDYxLCA2MiwgNjQsIDY2LCA2OCwgNzEsIDgyLCAw
IH07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KV2FzIG11bHRpcGxpZXIgNTkgZHJvcHBlZCBmcm9tIG1l
c29uOGJfaGRtaV9wbGxfbXVsdF90YWJsZVtdIGJ5IG1pc3Rha2U/CldpdGhvdXQgaXQsIHJlcXVl
c3RzIGZvciBtZXNvbjhiX2hkbWlfcGxsX2RjbyBpbiB0aGUgWzU5ICogcGFyZW50X3JhdGUsCjYw
ICogcGFyZW50X3JhdGUpIHJhbmdlIGZhbGwgYmFjayB0byBtID0gNTYgYW5kIHNhdHVyYXRlIGF0
CmZyYWMgPSBmcmFjX21heCAtIDEuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAxLW1lc29uX3JlZmFjdG9yX24tdjMtMC1mODVh
NDQ2MGZkODBAYW1sb2dpYy5jb20/cGFydD0xMwoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
