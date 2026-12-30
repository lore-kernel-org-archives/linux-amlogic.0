Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE18606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qrD9xpnj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAANtc3d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xf+VYZDENVTkflcR78T6qsPsSuOh2qsfyCQkdHpcYsM=; b=qrD9xpnj5py5KZSjFNT9d8k7Yo
	rZvYKBilIEUm/qzTMDqKimZCRzZYOyKdf1+30Q4HKyFrcf/awzI0i/SeE4fEgl4B93gBFXVqznlhp
	5XEGcq1iEa4d9tljCB/joInlrPnbvjlrU4dPseofnSA5pLIAZemaCBrlwPlSwCnsPTgGLaj1rxSJ/
	j2jNB8aOnRVItaS+/vb0WnDG7zXBlsbFuGyfBcgKocWHPRWVyPUNFIoOSmabhWbLyR0pxxZmco6fY
	PxU6ROsDgi+Bds8NcVddGW06X3QnNGPL5mUiFoIHUhCE99d4q9xwKMS/Tg0qMftNnzpu5mmbFjxXc
	7stWpnmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Mg-00000006YVY-0PaI;
	Wed, 30 Dec 2026 22:41:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Me-00000006YVS-1Ukx
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:41:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B963B43858;
	Wed, 30 Dec 2026 22:41:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A2D1F000DA;
	Wed, 30 Dec 2026 22:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670507;
	bh=DMD+T5TcmRwCx+bRCEMLL5rwwYREEmCg3PZnfic/64o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nAANtc3dLxgRV5Jd7gZRzApRgACfH9tmpmuXa6+FZFhIYHIn/rKLKkhF+2ksM9XM/
	 /zPItovFvGb8crGTXZyjYyaalK5v4XFQLnin0rORkdPGfbumA5KvkiAMQa33hO90k6
	 DwCoCzoDeV/NwkbYHxULkMERWJhXBb7KTbBvBfB8wdTT5bs6GjLX9WRxZ+txqPzAP+
	 1yB6g1DbITbG7c3l+nbdk3UCpNa2ha3SMbGhHayGS1a5GrP/TlQYA/J4zUZGjXvbZf
	 3VjAznygOaeP6x+eGV8XWjEyyepMk68X9z1+TQl0IPUiFZlFvpDyN7pwzRqYSWsfYb
	 n288jfpNsotiw==
Message-ID: <sashiko-outbox-293379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/15] clk: do not follow a reparented clock in
 clk_change_rate()
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
 <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 22:41:47 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGNsazogY2xrX2NoYW5nZV9y
YXRlKCkgcmV3aW5kcyBsaXN0IHdhbGsgYW5kIGNhbiBsb29wCiAgaW5maW5pdGVseSBvbiByZXBh
cmVudAotLQoKY29tbWl0IGVjZTQ5MWMwNzAyMmMwMTk0NzFlODU2Mzg4YThlNGRhM2Y3NTA3ZWYK
QXV0aG9yOiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0QGJheWxpYnJlLmNvbT4KCmNsazogZG8gbm90
IGZvbGxvdyBhIHJlcGFyZW50ZWQgY2xvY2sgaW4gY2xrX2NoYW5nZV9yYXRlKCkKClRoaXMgY29t
bWl0IHJlZnJlc2hlcyB0aGUgc2F2ZWQgbmV4dCBwb2ludGVyIHRtcCBmcm9tIGNoaWxkLT5jaGls
ZF9ub2RlLm5leHQKYWZ0ZXIgY2xrX2NoYW5nZV9yYXRlKGNoaWxkKSByZXR1cm5zIGlmIGNoaWxk
LT5wYXJlbnQgaXMgc3RpbGwgY29yZSwgc28gdGhlCnNhZmUgbGlzdCB3YWxrIGRvZXMgbm90IGZv
bGxvdyBhIG5leHQgY2hpbGQgdGhhdCB3YXMgcmVwYXJlbnRlZCBhd2F5LgoKPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9jbGsvY2xrLmMgYi9kcml2ZXJzL2Nsay9jbGsuYwo+IGluZGV4IGRkODZlMDc4
YzEyZTUuLjVmMWMyYThjYTNkZDYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvY2xrLmMKPiAr
KysgYi9kcml2ZXJzL2Nsay9jbGsuYwo+IEBAIC0yNTQ5LDE0ICsyNTQ5LDIxIEBAIHN0YXRpYyB2
b2lkIGNsa19jaGFuZ2VfcmF0ZShzdHJ1Y3QgY2xrX2NvcmUgKmNvcmUpCj4gIAkJKHZvaWQpY2xr
X2NhbGNfbmV3X3JhdGVzKGNvcmUsIGNvcmUtPm5ld19yYXRlKTsKPiAgCj4gIAkvKgo+IC0JICog
VXNlIHNhZmUgaXRlcmF0aW9uLCBhcyBjaGFuZ2VfcmF0ZSBjYW4gYWN0dWFsbHkgc3dhcCBwYXJl
bnRzCj4gLQkgKiBmb3IgY2VydGFpbiBjbG9jayB0eXBlcy4KPiArCSAqIFVzZSBzYWZlIGl0ZXJh
dGlvbiwgYXMgc29tZSBwcm92aWRlcnMgY2hhbmdlIHRoZSB0b3BvbG9neSBvciB1c2UgdGhlCj4g
KwkgKiBjb25zdW1lciBBUEkgaW4gLnNldF9yYXRlKCksIGFuZCBtYXkgbW92ZSB0aGUgY3VycmVu
dCBjaGlsZC4gVGhpcyBpcwo+ICsJICogd3Jvbmc6IHRoZSBmcmFtZXdvcmsgaXMgd2Fsa2luZyB0
aGUgdHJlZS4gV2l0aG91dCB0aGVtLCBhIHBsYWluIHdhbGsgaXMKPiArCSAqIGVub3VnaC4KPiAg
CSAqLwo+ICAJaGxpc3RfZm9yX2VhY2hfZW50cnlfc2FmZShjaGlsZCwgdG1wLCAmY29yZS0+Y2hp
bGRyZW4sIGNoaWxkX25vZGUpIHsKPiAgCQkvKiBTa2lwIGNoaWxkcmVuIHdobyB3aWxsIGJlIHJl
cGFyZW50ZWQgdG8gYW5vdGhlciBjbG9jayAqLwo+ICAJCWlmIChjaGlsZC0+bmV3X3BhcmVudCAm
JiBjaGlsZC0+bmV3X3BhcmVudCAhPSBjb3JlKQo+ICAJCQljb250aW51ZTsKPiArCj4gIAkJY2xr
X2NoYW5nZV9yYXRlKGNoaWxkKTsKPiArCj4gKwkJLyogVGhlIGNoYW5nZSBtYXkgaGF2ZSBtb3Zl
ZCB0aGUgbmV4dCBjaGlsZDogcGljayBpdCBhZ2FpbiAqLwo+ICsJCWlmIChjaGlsZC0+cGFyZW50
ID09IGNvcmUpCj4gKwkJCXRtcCA9IGNoaWxkLT5jaGlsZF9ub2RlLm5leHQ7Cj4gIAl9CgpbU2V2
ZXJpdHk6IEhpZ2hdCkNhbiB0aGlzIHJld2luZCB0aGUgY29yZS0+Y2hpbGRyZW4gd2FsayBhbmQg
bG9vcCBmb3JldmVyIGlmIGNoaWxkIGlzCnJlcGFyZW50ZWQgYmFjayB0byBjb3JlPwoKY2xrX3Jl
cGFyZW50KCkgYWx3YXlzIGluc2VydHMgY2hpbGRfbm9kZSBhdCB0aGUgaGVhZCBvZgpuZXdfcGFy
ZW50LT5jaGlsZHJlbiB2aWEgaGxpc3RfYWRkX2hlYWQoKS4gIElmIGNsa19jaGFuZ2VfcmF0ZShj
aGlsZCkgbW92ZXMKY2hpbGQgYXdheSBhbmQgYmFjayB0byBjb3JlLCBjaGlsZC0+cGFyZW50ID09
IGNvcmUgc3RpbGwgaG9sZHMsIGJ1dCBjaGlsZApub3cgc2l0cyBhdCB0aGUgaGVhZCBhaGVhZCBv
ZiBhbHJlYWR5LXZpc2l0ZWQgc2libGluZ3MuCgpGb3IgZXhhbXBsZSwgZHJpdmVycy9jbGsvaW14
L2Nsay1jcHUuYzpjbGtfY3B1X3NldF9yYXRlKCkgc3dpdGNoZXMgY3B1LT5tdXgKdG8gY3B1LT5z
dGVwIGFuZCBiYWNrIHRvIGNwdS0+cGxsIG9uIGV2ZXJ5IGNhbGwsIHdoaWNoIHJlLXJ1bnMKY2xr
X2NoYW5nZV9yYXRlKCkgb24gZWFybGllciBzaWJsaW5ncy4KCk9uIGkuTVg3VUxQIChkcml2ZXJz
L2Nsay9pbXgvY2xrLWlteDd1bHAuYzppbXg3dWxwX2Nsa19zY2cxX2luaXQoKSksCnNjc19zZWwg
YW5kIGhzcnVuX3Njc19zZWwgYm90aCBzaGFyZSBzcGxsX3NlbCBhcyBwYXJlbnQuICBFYWNoIHZp
c2l0IG1vdmVzCnRoZSBjdXJyZW50IGNoaWxkIGFoZWFkIG9mIHRoZSBvdGhlciwgc28gcmVzZXR0
aW5nIHRtcCB0bwpjaGlsZC0+Y2hpbGRfbm9kZS5uZXh0IGxvb3BzIGJldHdlZW4gdGhlbSBmb3Jl
dmVyIHVuZGVyIHByZXBhcmVfbG9jay4KCk9ubHkgcmVmcmVzaGluZyB0bXAgd2hlbiB0aGUgcHJl
dmlvdXNseSBzYXZlZCBuZXh0IGNoaWxkIGhhcyBhY3R1YWxseSBsZWZ0CmNvcmUtPmNoaWxkcmVu
IHdvdWxkIGF2b2lkIHJld2luZGluZyB0aGUgd2Fsay4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMzAtY2xrLWNjZi1yYW5nZS1m
aXh1cHMtdjItMC1iZmE1NTM3NWRlYjBAYmF5bGlicmUuY29tP3BhcnQ9NwoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5n
IGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
